From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Mon, 20 May 2019 17:31:06 +0000
Message-ID: <61312.c494080344@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#issuecomment-494080344
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some research on the syntax of `dsm.sys` and some tests.  The youngest update of the branch is based on the results.

First off, some notes on server options:

* `dsm.sys` contains sections per server, so-called "stanzas", similar to "Host" sections in `ssh_config`.  Each stanza has a name, followed by that stanza's configuration.  In contrast to ssh, users may only connect to servers declared in the system-wide `dsm.sys` file.
* To represent the stanza structure, this pull request's `tsm` module provides the option `tsmClient.servers`, containing an attrset that maps stanza names to their respective configuration attrsets (similar to `users.users` with user configuration).  The stanza's options include some of the most important or commonly used options (`server`, `port`, ...), furthermore the option `extraConfig` containing another attrset that is directly mapped into key-value-pairs in the respective stanza.
* The declaration of stanzas with `tsmClient.servers` happens independently of an optional systemd service that might invoke `dsmc`.  Depending on the usecase, these stanzas and the TSM client in general may be used for things other than pure backup operations.  Therefore, the global configuration option is now called `tsmClient` instead of `tsmBackup`.
* To use a stanza for regular systemd-controlled system backup, the user may provide the name of the stanza to the option `tsmClient.service.servername`.

I also tried to feed logging into syslog/journal, ultimately to no avail:

* There are several ways to control where the client writes its log output to:
    * The `dsm.sys` option `errorlogname` takes a filename where logs are to be written to.
    * The environment variable `$DSM_LOG` takes a filename where logs are to be written to.  If `$DSM_LOG` ends with a slash, it is treated as a directory name and the base name `dsmerror.log` will be appended automatically.
    * If none is given, TSM acts as if `$DSM_LOG` points to the current working directory.  Consequently, `$DSM_LOG/dsmerror.log` will be used.
* TSM tries to create the logging directory if it does not exist.
* If TSM cannot create its log file/dir, it aborts.
* To summarize, I failed to convince TSM to use syslog.  However, the systemd service writes detailed output to stdout/stderr in addition to the logfile.
* As TSM uses a (sensible) default for `$DSM_LOG`, I removed the default from the wrapper scripts.
* TSM creates several logfiles.  I observed `dsminstr.log`, `citScanOutput.xml` being created in the same directory that also contains `dsmerror.log`.  As not all filenames document their ancestry clearly, I decided to use `/var/lib/tsm-client/` as logging directory of the system backup service.  Putting these files directly into `/var/log` (as did the outdated versions of this pull request) would litter that directory with confusingly-named log files.

Further notable changes:

* It turned out that `dsmc` works well with `$DSM_CONFIG` unset, so I removed this variable from the wrapper scripts as well.
* The backup systemd service uses `/var/lib/tsm-client` as `$HOME` directly.
* Some options changed their names to be more consistent.
* The docs on the `commmethod` stanza key explain that TSM uses IPv4 or IPv6 (depending on dns lookup result) if `v6tcpip` is selected.  So that's now the default as I guess it's what most users would like.
* The default value of `inclucdeExclude` is removed as the `mkForce`-comment seemed to be too confusing.  Compression is off by default, anyway.
* Several assertions check for inconsistencies (e.g. default servername not in stanza attrset).  In particular, as TSM ignores upper and lower case in server/stanza names and option names, several checks are in place to prevent duplicate definition of server/stanza names and option names via differing capitalization.
* I learned that stanza names cannot have more than 64 characters and network ports (used by TSM) cannot be higher than 32767.  The option declarations reflect these restrictions.

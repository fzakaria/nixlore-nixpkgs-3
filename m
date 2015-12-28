From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: Compile with '--with-iologdir' to improve build purity
Date: Mon, 28 Dec 2015 16:41:48 +0000
Message-ID: <11983.c167600994@nixpkgs.nixlore.dev>
In-Reply-To: <11983@nixpkgs.nixlore.dev>
References: <11983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11983#issuecomment-167600994
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's documented in `man sudoers`:

```
log_input         If set, sudo will run the command in a pseudo tty and log all user input.  If
                   the standard input is not connected to the user's tty, due to I/O redirection
                   or because the command is part of a pipeline, that input is also captured and
                   stored in a separate log file.  This flag is off by default.

                   Input is logged to the directory specified by the iolog_dir option
                   (/var/log/sudo-io by default) using a unique session ID that is included in
                   the normal sudo log line, prefixed with “TSID=”.  The iolog_file option may be
                   used to control the format of the session ID.
```

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Sat, 21 Oct 2017 20:37:06 +0000
Message-ID: <29628.c338430725@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#issuecomment-338430725
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh I _finally_ played with this and it worked great!

However I did run into problems when trying to build the changes both locally and with a hydra instance, not sure why tho.
```
$ nix-build -A linuxkit-builder
these derivations will be built:
  /nix/store/4phpgsxfhc461mbc33w4i0h5j3bkz2bl-linux-4.9.50-linuxkit.drv
  /nix/store/m8hchk7kyk03lq86xqz1mq0pjjib999z-linux-4.9.50-linuxkit-shrunk.drv
  /nix/store/amv0milaqk8xwqfdjxhdh1jdb6l1pvb3-initrd-utils.drv
  /nix/store/j8nywk18n1dhpqyrv5gajprwd237hm9i-vm-run-stage2.drv
  /nix/store/cdkgk5ay93i611bjl8imab78nzbz6z5d-tarball.drv
  /nix/store/m0l7yyjvb3k43d48ak08i16zfwfc6fds-vm-run-stage1.drv
  /nix/store/vwsfs82akrnvqfwpiyilcs0l5hxj4906-initrd.drv
  /nix/store/x383jwmwm9312wqna5vdmngxq1fnm2g8-linuxkit-builder.drv
error: unable to start any build; either increase '--max-jobs' or enable distributed builds

$ nix-build -E 'with import <nixpkgs> {}; runCommand "foo" {} "uname"'
these derivations will be built:
  /nix/store/9ls40nsx6l6yzv7k66vvwsrcl9mmhli6-foo.drv
building '/nix/store/9ls40nsx6l6yzv7k66vvwsrcl9mmhli6-foo.drv'...
copying 0 paths...
building '/nix/store/9ls40nsx6l6yzv7k66vvwsrcl9mmhli6-foo.drv' on 'ssh://mac1'
building path(s) ‘/nix/store/asj9isbqa0vzz3qzw8m4aw88j0jg4bfr-foo’
Darwin

$ nix-build -E 'with import <nixpkgs> { system = "x86_64-linux"; }; runCommand "foo" {} "uname"'
these derivations will be built:
  /nix/store/zi7rjhxnbcp4c6538zkfpgi056r9rddc-foo.drv
building '/nix/store/zi7rjhxnbcp4c6538zkfpgi056r9rddc-foo.drv'...
copying 0 paths...
building '/nix/store/zi7rjhxnbcp4c6538zkfpgi056r9rddc-foo.drv' on 'ssh://nixos1'
building path(s) ‘/nix/store/ipl7p2sncnfgwn940dgqv2dmya7mjjkk-foo’
Linux
```

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix busybox shell: fix config and enable expected features
Date: Tue, 13 Feb 2018 23:59:00 +0000
Message-ID: <34628.c365447390@nixpkgs.nixlore.dev>
In-Reply-To: <34628@nixpkgs.nixlore.dev>
References: <34628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34628#issuecomment-365447390
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's new enough but I think NixOS needs to be equally new....

Anyway, I can confirm the busybox on the aarch64 community builder isn't fixed yet:

```console
$ nix-store -q --references $(which nix)|grep busy
/nix/store/mrbj338a1j2y712mgkyis9v4gpcd5qk7-busybox-1.28.0

[dtz@nixos:~]$ nix log /nix/store/mrbj338a1j2y712mgkyis9v4gpcd5qk7-busybox-1.28.0|grep GETOPT
[0.0 MiB DL]
getopt (5.6 kb) (GETOPT) [Y/n/?] (NEW) n
  getopts builtin (ASH_GETOPTS) [Y/n] (NEW) n
getopt (5.6 kb) (GETOPT) [N/y/?] n
  getopts builtin (ASH_GETOPTS) [N/y] n
getopt (5.6 kb) (GETOPT) [N/y/?] n
  getopts builtin (ASH_GETOPTS) [N/y] n

[dtz@nixos:~]$ 
```

vs locally (fixed):

```console
$ nix log $(nix-store -q --references $(which nix)|grep busy)|grep GETOPT
getopt (5.6 kb) (GETOPT) [Y/n/?] (NEW) n
  getopts builtin (ASH_GETOPTS) [Y/n] (NEW) n
getopt (5.6 kb) (GETOPT) [N/y/?] n
  getopts builtin (ASH_GETOPTS) [N/y] n
parseconfig: removing CONFIG_ASH_GETOPTS
parseconfig: setting CONFIG_ASH_GETOPTS=y
getopt (5.6 kb) (GETOPT) [N/y/?] n
  getopts builtin (ASH_GETOPTS) [Y/n] y
```

(these commands are a bit brittle but hopefully you get the idea :))

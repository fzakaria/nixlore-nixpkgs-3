From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Sat, 02 Nov 2019 23:48:41 +0000
Message-ID: <72597.c549091291@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549091291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `programs.gnupg.agent.enable = true` configures a per-user systemd.socket, which should spawn a pinentry.

Any idea why would the incorrect program being spawned? I see in strace the socket being touched

```
stat("/run/user/1000/gnupg/d.jqwquw8s9twbbk9ds3oi4ice/S.gpg-agent", {st_mode=S_IFSOCK|0700, st_size=0, ...}) = 0
socket(AF_UNIX, SOCK_STREAM, 0)         = 3
stat("/run/user/1000/gnupg/d.jqwquw8s9twbbk9ds3oi4ice/S.gpg-agent", {st_mode=S_IFSOCK|0700, st_size=0, ...}) = 0
connect(3, {sa_family=AF_UNIX, sun_path="/run/user/1000/gnupg/d.jqwquw8s9twbbk9ds3oi4ice/S.gpg-agent"}, 61) = 0
read(3, "OK Pleased to meet you, process "..., 1002) = 38
```

> ```
> execve("/nix/store/rv2ihwxj7siybjv6558n8wqf853w01az-gnupg-2.2.17/bin/pinentry", ["pinentry"], 0x7ffff0004360 /* 53 vars */) = -1 ENOENT (No such file or directory)
> ```

Where are you getting this from. I do not see anything like that even though I use `strace -f`.

> no idea why `stdenv.lib.getOutput` doesn't fail eval.

We have

    pkg.${output} or pkg.out or pkg

in there. I  would say that silent fallback is not desirable.

> @jtojnar mind filing a PR?

Sure, once I make gpg working again so I can sign the commit.

From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 414 -> 415
Date: Fri, 01 Jan 2027 18:13:33 +0000
Message-ID: <609347.r6585199866@nixpkgs.nixlore.dev>
In-Reply-To: <609347@nixpkgs.nixlore.dev>
References: <609347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609347#pullrequestreview-6585199866
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/0a961f2ba865a8881a7689536f72d7a37a9b0c9b/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/609347/commits/1d91f03b86ed8143b989414469ac53caf5f6b79c) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0a961f2ba865a8881a7689536f72d7a37a9b0c9b).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `pkgs{,Cross.{aarch64-multiplatform,musl64},Static,i686Linux}.xterm` build
- [x] `pkgs.xterm.tests` build/pass (in contrast to @r-ryantm's report)
- [x] `${pkgsStatic.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` respects color settings in `.Xresources`
- [x] `${pkgs.xterm}/bin/xterm -n my-title` uses proper window name
- [x] `${pkgs.xterm}/bin/xterm python3` starts Python in terminal

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

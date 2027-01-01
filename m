From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 7.3.0 -> 7.4.0
Date: Fri, 01 Jan 2027 18:15:13 +0000
Message-ID: <609918.r6585207415@nixpkgs.nixlore.dev>
In-Reply-To: <609918@nixpkgs.nixlore.dev>
References: <609918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609918#pullrequestreview-6585207415
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/0a961f2ba865a8881a7689536f72d7a37a9b0c9b/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/609918/commits/a66dae0d1ac97806932b660a2f7e4266cc9b77de) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0a961f2ba865a8881a7689536f72d7a37a9b0c9b).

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

- [x] license matches upstream
- [x] `pkgs{,Cross.aarch64-multiplatform,Static,i686Linux}.iproute2` build
- [ ] `pkgsCross.musl64.iproute2` cannot be built, as a dependency (`sqlite`) fails, also without the commit
- [x] `pkgs.iproute2.tests` build/pass  (*also tested by @r-ryantm, see above*)
- [x] `ip link`, `ip addr`, `ip route` produce plausible output for `pkgs{,Static}.iproute2`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

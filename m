From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Sat, 21 Apr 2018 07:05:58 +0000
Message-ID: <39117.rc183202373@nixpkgs.nixlore.dev>
In-Reply-To: <39117.rc182605335@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev> <39117.rc182605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#discussion_r183202373
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -37,15 +37,13 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      cmake python2 pkgconfig yasm autoconf automake libtool m4

I have old mild knowledge of C++ builds. I used to C++ years ago, when Ninja was not around.

So:
If I add `ninja` to `nativeBuildInputs` system tries to use it and fails:
```
Build is configured!
You may now cd into ./build and run make (/nix/store/h9w5yn61phv86iirl273bpw5ksq98fzz-gnumake-4.2.1/bin/make).
building
no build.ninja, doing nothing
glibPreInstallPhase
installing
install flags: install
ninja: error: loading 'build.ninja': No such file or directory
builder for '/nix/store/38fygqhfawrhni6f166dl5ds8akhdgyb-handbrake-1.0.7.drv' failed with exit code 1
```

If I, while adding `ninja`, also remove `autoconf` and `automake` - it just falls flat the same way.

Obviously there is more steps needed here. Or HandBrake dudes do it the old way.

So from the hip, it did not went.

From first look at different NixPkgs sources - there is all that Ninja needs, to switch to it.

In a time I can try to understand more of what are you talking about or take your guidance.

It can be next PRs. Or in this one if you think so.

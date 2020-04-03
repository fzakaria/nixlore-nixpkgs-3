From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Fri, 03 Apr 2020 12:10:47 +0000
Message-ID: <84160.rc402960002@nixpkgs.nixlore.dev>
In-Reply-To: <84160.patch.3ceefd208642@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev> <84160.patch.3ceefd208642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#discussion_r402960002
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/quaternion/default.nix b/pkgs/applications/networking/instant-messengers/quaternion/default.nix
> @@ -1,46 +1,55 @@
> [...]
> -      rev   = "${prefix}${version}";
> -      inherit sha256;
> -    };
> -
> -    buildInputs = [ qtbase qtmultimedia qtquickcontrols qtkeychain library libsecret ];
> -
> -    nativeBuildInputs = [ cmake qttools ];
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```

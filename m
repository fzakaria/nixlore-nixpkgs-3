From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Fri, 21 Sep 2018 00:23:48 +0000
Message-ID: <46674.rc219355288@nixpkgs.nixlore.dev>
In-Reply-To: <46674.rc219262276@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev> <46674.rc219262276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#discussion_r219355288
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +# The upstream has several named presets for CPPFLAGS whose names will be passed in buildConfigName.
> +
> +stdenv.mkDerivation rec {
> +  name = "mkspiffs-${version}";
> +  version = "0.2.3";
> +
> +  src = fetchgit {
> +    url = "https://github.com/igrr/mkspiffs";

However, for `fetchFromGitHub` there is `fetchSubmodules = true;` which does what I want.

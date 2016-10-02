From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: init at 0.53.0
Date: Sun, 02 Oct 2016 12:48:54 +0000
Message-ID: <19161.rc81469596@nixpkgs.nixlore.dev>
In-Reply-To: <19161.patch.bfe3f70fc8ea@nixpkgs.nixlore.dev>
References: <19161@nixpkgs.nixlore.dev> <19161.patch.bfe3f70fc8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19161#discussion_r81469596
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    };
> +  };
> +in stdenv.mkDerivation {
> +  name = "notepadqq-${version}";
> +  src = sources.src;
> +
> +  buildInputs = [
> +    pkgconfig which qtbase.qtsvg qtbase.qtwebkit qtbase.qttools

You can move `pkgconfig` and `which` (if used only during the build) to `nativeBuildInputs`, makes no practical difference outside of cross compilation, though.

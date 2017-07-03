From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: init at 1.8
Date: Mon, 03 Jul 2017 19:19:24 +0000
Message-ID: <27015.rc125346458@nixpkgs.nixlore.dev>
In-Reply-To: <27015.patch.6fd51f96fe99@nixpkgs.nixlore.dev>
References: <27015@nixpkgs.nixlore.dev> <27015.patch.6fd51f96fe99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27015#discussion_r125346458
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/qbs/default.nix b/pkgs/development/tools/build-managers/qbs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mv $out/usr/local/* "$out"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Qbs is a tool that helps simplify the build process for developing projects across multiple platforms";

`description` should not contain the name of the package. See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.

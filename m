From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Thu, 02 Mar 2017 19:48:53 +0000
Message-ID: <23393.rc104014322@nixpkgs.nixlore.dev>
In-Reply-To: <23393@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#discussion_r104014322
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dsymutil/default.nix b/pkgs/os-specific/darwin/dsymutil/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +assert stdenv.isDarwin;
> +
> +stdenv.mkDerivation {
> +  name = "dsymutil";
> +  src = "/usr/bin/dsymutil";
> +
> +  unpackPhase = "true";
> +  dontBuild = true;

I prefer `phases = [ "installPhase" ];` for things like this, since none of the other phases are needed.

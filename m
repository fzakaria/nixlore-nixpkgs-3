From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: init at 2017-01-23
Date: Sat, 01 Jul 2017 12:30:13 +0000
Message-ID: <27002.rc125161569@nixpkgs.nixlore.dev>
In-Reply-To: <27002.patch.f075c0c9fa76@nixpkgs.nixlore.dev>
References: <27002@nixpkgs.nixlore.dev> <27002.patch.f075c0c9fa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27002#discussion_r125161569
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gen-oath-safe/default.nix b/pkgs/tools/security/gen-oath-safe/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mcepl";
> +    repo = "gen-oath-safe";
> +    rev = "fb53841";
> +    sha256 = "0018kqmhg0861r5xkbis2a1rx49gyn0dxcyj05wap5ms7zz69m0m";
> +  };
> +
> +  phases = [

Don't do this. There's no reason for it and it may break things. If you do not need a phase, just write something like `buildPhase = ":";`.

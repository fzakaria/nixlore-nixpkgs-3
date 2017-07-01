From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: init at 2017-01-23
Date: Sat, 01 Jul 2017 16:00:24 +0000
Message-ID: <27002.rc125164380@nixpkgs.nixlore.dev>
In-Reply-To: <27002.rc125161569@nixpkgs.nixlore.dev>
References: <27002@nixpkgs.nixlore.dev> <27002.rc125161569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27002#discussion_r125164380
X-GitHub-Login: makefu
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

Not sure what the difference should be as `buildPhase = ":";` may also override behavior in the future which could break the build. Newly introduced phases may also break the build.
if explicitly setting phases is deemed as a bad practice then it might be a good idea to add the recommendation somewhere in the nixpkgs manual.

Nevertheless i will change the package build according to your recommendations.

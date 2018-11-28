From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Wed, 28 Nov 2018 10:53:32 +0000
Message-ID: <51110.rc237032734@nixpkgs.nixlore.dev>
In-Reply-To: <51110.rc236842520@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev> <51110.rc236842520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#discussion_r237032734
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -1,26 +1,33 @@
> [...]
> -   propagatedBuildInputs = [ jre ] ;
> -  buildInputs = [ makeWrapper gnused ] ;
> -   phases = "installPhase";
> -   installPhase = ''
> +
> +  propagatedBuildInputs = [ jre ] ;
> +
> +  phases = "installPhase";

Thanks again for helping out on this. I've added the flags you mention, I also override the unpackPhase, so there are no errors occuring during the build. Is this an ok way of doing this? Without it, my build did actually stall locally.

I've also removed the sed patching, it was not necessary it seems.

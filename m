From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: csound-manual by using newer git revision
Date: Fri, 15 Mar 2019 02:19:58 +0000
Message-ID: <57663.rc265830215@nixpkgs.nixlore.dev>
In-Reply-To: <57663.rc265828554@nixpkgs.nixlore.dev>
References: <57663@nixpkgs.nixlore.dev> <57663.rc265828554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57663#discussion_r265830215
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/csound-manual/default.nix b/pkgs/applications/audio/csound/csound-manual/default.nix
> @@ -1,18 +1,19 @@
> [...]
> -    url = "https://github.com/csound/manual/archive/${version}.tar.gz";
> -    sha256 = "1v1scp468rnfbcajnp020kdj8zigimc2mbcwzxxqi8sf8paccdrp";
> -  };
>  
> +  src = fetchFromGitHub {
> +    owner = "csound";
> +    repo = "manual";
> +    rev = "3b0bdc83f9245261b4b85a57c3ed636d5d924a4f";

Yes, I've asked the maintainers to do a release. I'll push harder for it maybe. Will check back tomorrow or this weekend, otherwise this can be merged like this (with pname and version as rev)

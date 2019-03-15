From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: csound-manual by using newer git revision
Date: Fri, 15 Mar 2019 02:07:24 +0000
Message-ID: <57663.rc265828554@nixpkgs.nixlore.dev>
In-Reply-To: <57663.patch.27f845a20a87@nixpkgs.nixlore.dev>
References: <57663@nixpkgs.nixlore.dev> <57663.patch.27f845a20a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57663#discussion_r265828554
X-GitHub-Login: ryantm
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

```suggestion
    rev = version;
```
If you use the tagged git version instead of the SHA hash, the derivation will be more amenable to automated updating.

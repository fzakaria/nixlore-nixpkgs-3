From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create top-level fonts namespace
Date: Mon, 26 Sep 2016 19:56:52 +0000
Message-ID: <18928.rc80558607@nixpkgs.nixlore.dev>
In-Reply-To: <18928.rc80413881@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev> <18928.rc80413881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928#discussion_r80558607
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/fonts.nix b/pkgs/top-level/fonts.nix
> @@ -0,0 +1,267 @@
> [...]
> +
> +  clearlyU = callPackage ../data/fonts/clearlyU { };
> +
> +  cm-unicode = callPackage ../data/fonts/cm-unicode {};
> +
> +  crimson = callPackage ../data/fonts/crimson {};
> +
> +  dejavu = lowPrio (callPackage ../data/fonts/dejavu-fonts {

I'm inclined to agree that allowing different names in this case makes sense. But I would suggest adopting Debian style package name with a `fonts-` prefix rather than a `-fonts` suffix for all font packages, so that alphanumeric sorting clumps them together. That is, `fonts-google`, `fonts-dejavu`, `fonts-font-awesome`, etc.

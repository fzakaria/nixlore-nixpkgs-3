From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:45:48 +0000
Message-ID: <16540.rc87395816@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87395816
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,170 @@
> [...]
> +      Type = "Architecture";
> +      Name = "Standard Architectures (including 64-bit)";
> +      RealArchitectures = [ "x86_64" ];
> +		  ArchitectureSetting = "ARCHS_STANDARD_INCLUDING_64_BIT";
> +    }
> +  ];
> +
> +  PackageTypes = [

I'm not necessarily opposed to putting this stuff in here, but could you add some comments on this nix-plist stuff explaining whether it differs from upstream in meaningful ways, or in general how customized it is?

I'm thinking a few months down the line when @grp has made improvements upstream and we want to pull more stuff in from `xcbuild` and I'll be unsure whether this stuff is picked from upstream with minor changes, or hand-written from scratch for our purposes, or is literally identical to upstream except in Nix rather than plists, etc.

Does that make sense?

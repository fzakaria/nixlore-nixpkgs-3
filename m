From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Thu, 15 Dec 2016 08:24:37 +0000
Message-ID: <21150.rc92562451@nixpkgs.nixlore.dev>
In-Reply-To: <21150.rc92436912@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.rc92436912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92562451
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://fedorahosted.org/released/${name}/${name}-${version}.tar.gz";
> +    sha256 = "3fd8fe8e6ee9f50b33eecd1bcccfaa44791f30d4e5f3113ba91457ba5f411f85";
> +  };
> +
> +  preConfigure = ''
> +    cd "$NIX_BUILD_TOP/$name-$version"

To be honest, I didn't even look at @benwbooth's original submission properly. I'm using this opportunity to clean up all of it. Do you think it's a good idea to update to the latest SSSD before finalizing the submission? There seem to have been a couple of releases ever since.

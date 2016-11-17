From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.3.1 -> 1.5.0
Date: Thu, 17 Nov 2016 22:30:15 +0000
Message-ID: <20459.rc88561942@nixpkgs.nixlore.dev>
In-Reply-To: <20459.rc88557015@nixpkgs.nixlore.dev>
References: <20459@nixpkgs.nixlore.dev> <20459.rc88557015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20459#discussion_r88561942
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
> @@ -2,15 +2,29 @@
> [...]
> +  minor = "5";
> +  patch = "0";
> +  rev = "66f10023539b5e0e27485a34048366ca1133872f";
>    goPackagePath = "github.com/digitalocean/doctl";
>  
> +  excludedPackages = "\\("
> +    + stdenv.lib.concatStringsSep "\\|" ([ "doctl-gen-doc" "install-doctl" "release-doctl" ])
> +    + "\\)";

It should :joy: I'm learning the nix expression language lol, I like to complicate things :joy:

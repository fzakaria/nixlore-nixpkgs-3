From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Wed, 30 May 2018 19:54:01 +0000
Message-ID: <41242.rc191901732@nixpkgs.nixlore.dev>
In-Reply-To: <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r191901732
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    sha256 = "000mmv5iblnmwydfdvg5izli3vpb6l14xy4qy3smcikpf0h87fhl";
> +    stripRoot = false;
> +  };
> +
> +  buildInputs = [ autoPatchelfHook stdenv.cc.cc ];
> +
> +  installPhase = ''
> +  mkdir -p $out/bin

Nitpick: We use 4 Spaces in shell scripts and 2 in Nix code as indentation. 
https://nixos.org/nixpkgs/manual/#sec-syntax

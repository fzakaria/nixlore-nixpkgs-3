From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Fri, 07 Sep 2018 23:35:33 +0000
Message-ID: <46062.rc216110080@nixpkgs.nixlore.dev>
In-Reply-To: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev> <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#discussion_r216110080
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/scuttlebutt/patchwork/default.nix b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    desktopName = "Patchwork";
> +    genericName = "Patchwork";
> +    categories = "Network;";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase"];
> +
> +  buildIntputs = [ pythonPackages.binwalk p7zip ];

Since you're referring to `${binwalk}`, it doesn't need to be in `buildInputs`. `p7zip` either, since it isn't used. Why do I say neither I used? Well, buildIn**t**puts isn't the right name!

It seems `binwalk` can deal with the 7z dependency by itself, without it being in the PATH. (I additionally counter-verified by removing them locally.)

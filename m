From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Fri, 07 Sep 2018 23:09:25 +0000
Message-ID: <46062.rc216107375@nixpkgs.nixlore.dev>
In-Reply-To: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev> <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#discussion_r216107375
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/scuttlebutt/patchwork/default.nix b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    icon = "$out/share/patchwork/";
> +    comment = "Decentralized messanging and sharing app"; 
> +    desktopName = "Patchwork";
> +    genericName = "Patchwork";
> +    categories = "Network;";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase"];

Any particular reason to set `phases`? Most default phases should behave properly when not in presence of a "configure make make" project. AFAIUI, overriding this you could miss some important, but well hidden, free features (I don't have any source for this off the top of my head).

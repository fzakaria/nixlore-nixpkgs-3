From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 19:36:43 +0000
Message-ID: <39981.rc198960866@nixpkgs.nixlore.dev>
In-Reply-To: <39981.rc198915603@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.rc198915603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198960866
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/pybrial.nix b/pkgs/applications/science/math/sage/pybrial.nix
> @@ -0,0 +1,29 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "BRiAl";
> +      repo = "BRiAl";
> +      rev = "${version}";
> +      sha256 = "0qy4cwy7qrk4zg151cmws5cglaa866z461cnj9wdnalabs7v7qbg";
> +    };
> +
> +    preConfigure = "cd sage-brial";

As a small rant: I don't like that you have to explicitly specify the name the "real" source root will have after unpacking when using `sourceRoot`. For example in this case I have to specify `sourceRoot = "source/sage-brial"`. I'd prefer if the logic that is used to determine the `sourceRoot` would always be executed and just rename the `sourceRoot` to something standard, like `src`. I think ArchLinux does it that way. Than it can just be optional weather or not to additionally `cd` into `src`.

But yes, `sourceRoot` is the better option here. I don't remember why I didn't use it, if I even had a conscious reason.

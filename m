From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antfs-cli and openant: init at unstable-2017-02-11
Date: Sun, 19 Feb 2017 07:53:16 +0000
Message-ID: <22713.rc101911073@nixpkgs.nixlore.dev>
In-Reply-To: <22713.patch.59d2eeff841f@nixpkgs.nixlore.dev>
References: <22713@nixpkgs.nixlore.dev> <22713.patch.59d2eeff841f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22713#discussion_r101911073
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4659,6 +4659,37 @@ in {
> [...]
> +      repo = "openant";
> +      rev = "ed89281e37f65d768641e87356cef38877952397";
> +      sha256 = "1g81l9arqdy09ijswn3sp4d6i3z18d44lzyb78bwnvdb14q22k19";
> +    };
> +
> +    # Removes some setup.py hacks intended to install udev rules.
> +    # We do the job ourselves in postInstall below.
> +    patchPhase = ''

make it `postPatch` since that allows us to still pass in patches`

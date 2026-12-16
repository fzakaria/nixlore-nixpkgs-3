From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Wed, 16 Dec 2026 22:47:10 +0000
Message-ID: <600500.rc4954406690@nixpkgs.nixlore.dev>
In-Reply-To: <600500.patch.9208cba9ad54@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev> <600500.patch.9208cba9ad54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#discussion_r4954406690
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/printing-firefox-remote.nix b/nixos/tests/printing-firefox-remote.nix
> @@ -0,0 +1,82 @@
> [...]
> +    client = { ... }: {
> +      imports = [
> +        ./common/x11.nix
> +      ];
> +
> +      environment.etc = {
> +        "cups/lpoptions".text = "Default test-printer";
> +        "cups/client.conf".text = ''

uh what? Why are you hand-rolling something here? Isn't this what we have `services.printing.clientConf` for? Why don't you have `services.printing.enable`? I am very confused. I am also somewhat unconvinced you actually *need* firefox to show printing to a remote...

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Wed, 16 Dec 2026 23:01:18 +0000
Message-ID: <600500.rc4954553285@nixpkgs.nixlore.dev>
In-Reply-To: <600500.rc4954406690@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev> <600500.rc4954406690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#discussion_r4954553285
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

I made an adaptation of this test using just command line tools and TLS is working, including against openssl. I really don't think whatever issue you are seeing is in cups, especially with such a haunted test.

From: "kafu-densha" <kafu-densha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Wed, 16 Dec 2026 23:14:09 +0000
Message-ID: <600500.rc4954681153@nixpkgs.nixlore.dev>
In-Reply-To: <600500.rc4954406690@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev> <600500.rc4954406690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#discussion_r4954681153
X-GitHub-Login: kafu-densha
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

Yeah command line tools work, but that wasn't the point of this test. Printing with firefox specifically worked when cups was built with gnutls and not with openssl. And I think this is something we should monitor in case this happens after a cups update as well, as it breaks intended functionality.

If you can't print via a browser then that's pretty important to consider before merging something into nixos-stable especially.

I understand that this setup is relatively uncommon but I'm sure there are certainly other people relying on printing via a remote cups server working (via firefox and not just lp).

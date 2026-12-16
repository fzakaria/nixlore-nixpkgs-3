From: "kafu-densha" <kafu-densha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Wed, 16 Dec 2026 22:54:45 +0000
Message-ID: <600500.rc4954486955@nixpkgs.nixlore.dev>
In-Reply-To: <600500.rc4954406690@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev> <600500.rc4954406690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#discussion_r4954486955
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

also firefox is important for this test as one of the primary things I’m testing is firefox retrieving the printer capabilities without hanging. (which appears to happen when using openssl due to I believe something to do with the ipp request to get this data hanging due to not being able to negotiate tls)

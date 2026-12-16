From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Wed, 16 Dec 2026 23:20:09 +0000
Message-ID: <600500.rc4954739012@nixpkgs.nixlore.dev>
In-Reply-To: <600500.rc4954406690@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev> <600500.rc4954406690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#discussion_r4954739012
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216232009.ESGyvZaz1Mn_vAPXc3feqzuzoLlyXmt2XHi6_hnFhEw@z>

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

OH NOOOO our cups module is *very haunted*. I may try to fix it a bit, but i am starting to see what is going wrong... I think...

Also i disagree with the usefulness of this test. Firefox takes ~5h to build on decent hardware *on top of all the staging closure between cups and firefox*, that is not something you can expect from maintainers updating cups.

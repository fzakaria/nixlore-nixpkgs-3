From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.chromium: Port to Python
Date: Thu, 06 Feb 2020 14:45:39 +0000
Message-ID: <79352.rc375874983@nixpkgs.nixlore.dev>
In-Reply-To: <79352.patch.2e7d406b11d4@nixpkgs.nixlore.dev>
References: <79352@nixpkgs.nixlore.dev> <79352.patch.2e7d406b11d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79352#discussion_r375874983
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
> @@ -47,155 +47,218 @@ mapAttrs (channel: chromiumPkg: makeTest rec {
> [...]
> +    import shlex
> +    from contextlib import contextmanager, _GeneratorContextManager
> +
> +
>      # Run as user alice
> -    sub ru ($) {
> -      my $esc = $_[0] =~ s/'/'\\${"'"}'/gr;
> -      return "su - alice -c '$esc'";

can we not hardcode the `alice` user name into the test?
If we ever change it's going to be a pain, we can use 
https://github.com/NixOS/nixpkgs/blob/1013c2e3a6f4a94305047999537c45d8853572de/nixos/tests/gnome3.nix#L29 `name`.

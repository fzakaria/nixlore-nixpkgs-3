From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed apparmor module issue #26463
Date: Sun, 15 Mar 2020 18:16:32 +0000
Message-ID: <82659.rc392698645@nixpkgs.nixlore.dev>
In-Reply-To: <82659.patch.e3b364f33456@nixpkgs.nixlore.dev>
References: <82659@nixpkgs.nixlore.dev> <82659.patch.e3b364f33456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82659#discussion_r392698645
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -29,6 +39,577 @@ in
> [...]
> +     # prevent apparmor utilities from crashing.
> +     environment.etc."apparmor/logprof.conf".text =
> +      builtins.replaceStrings
> +      [
> +        "/usr"
> +      ]
> +      [
> +        "/nix/store/*"

I am not yet sure about the implications of this.
In NixOS not just root can install stuff to the /nix/store...

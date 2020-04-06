From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Mon, 06 Apr 2020 04:17:19 +0000
Message-ID: <73906.rc403821385@nixpkgs.nixlore.dev>
In-Reply-To: <73906.patch.b0f0003c6e2d@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev> <73906.patch.b0f0003c6e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#discussion_r403821385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
> @@ -110,7 +110,9 @@ lib.makeScope pkgs.newScope (self: with self; {
>    # We're using ubuntu and elementary's patchset due to reasons
>    # explained here -> https://github.com/elementary/greeter/issues/92#issuecomment-376215614
>    # Take note of "I am holding off on "fixing" this bug for as long as possible."
> -  elementary-settings-daemon = callPackage ./services/elementary-settings-daemon { };
> +  elementary-settings-daemon = callPackage ./services/elementary-settings-daemon {
> +    inherit (gnome3) gnome-desktop;

Ugh, we should move this to top-level as well.

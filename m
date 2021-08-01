From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: "Save as Admin" broken
Date: Sun, 01 Aug 2021 11:03:49 +0000
Message-ID: <49643.c890497365@nixpkgs.nixlore.dev>
In-Reply-To: <49643@nixpkgs.nixlore.dev>
References: <49643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49643#issuecomment-890497365
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, glad it works for you

you don't need tiddyldekstop and pdfarranger and pitch-compensation. All
overlays are independent from each other. It is just the overlay-vscode.nix
which you need in order to fix vscode

On Sat, 31 Jul 2021 at 20:55, Pablo Bollansée ***@***.***>
wrote:

> @schlichtanders <https://github.com/schlichtanders> 's fix worked for me.
> I removed all the extension stuff.
>
> To be sure, as these are my first few hours with NixOS, I created an
> overlay-vscode.nix file with the following in it:
>
> nixpkgs.overlays =
>     [
>       (import /etc/nixos/overlays/overlay-pdfarranger.nix)
>       (import /etc/nixos/overlays/overlay-tiddlydesktop.nix)
>       (import /etc/nixos/overlays/overlay-vscode.nix)
>       (import /etc/nixos/overlays/overlay-pitch-compensation.nix)
>     ];
>
> And then added
>
> nixpkgs.overlays =
>     [
>       (import /etc/nixos/overlays/overlay-pdfarranger.nix)
>       (import /etc/nixos/overlays/overlay-tiddlydesktop.nix)
>       (import /etc/nixos/overlays/overlay-vscode.nix)
>       (import /etc/nixos/overlays/overlay-pitch-compensation.nix)
>     ];
>
> to my configuration.nix.
>
> I tried removing everything not related to this specific fix, as to not
> have unwanted and/or unknown stuff on my system.
>
> Does that look about right? Or did I still get too much?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/49643#issuecomment-890390209>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABAO56BJ6Z6Y5CIO37T6R4DT2RBLLANCNFSM4GBOIBDA>
> .
>

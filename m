From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Speed up `nix-env -i`
Date: Sat, 28 Feb 2015 08:23:42 +0000
Message-ID: <6594.c76516889@nixpkgs.nixlore.dev>
In-Reply-To: <6594@nixpkgs.nixlore.dev>
References: <6594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76516889
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-env -i foo should first check if the attribute "foo" resolves to the
derivation named "foo". If not, it should do the normal search.

On Sat, Feb 28, 2015, 9:16 AM Данило Глинський (Danylo Hlynskyi) <
notifications@github.com> wrote:

> One issue I encountered in my setup, was that nix-env -i virtualbox
> installed nixos.pkgs.virtualboxUnstable instead of nixos.pkgs.virtualbox.
> So now I definitly do not understand how nix-env -i works
>
> @wmertens https://github.com/wmertens ok, I'll reopen in Nix
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76516711.

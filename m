From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env ignores NIX_PATH and -I
Date: Sun, 03 Mar 2013 09:07:42 +0000
Message-ID: <352.c14344080@nixpkgs.nixlore.dev>
In-Reply-To: <352@nixpkgs.nixlore.dev>
References: <352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352#issuecomment-14344080
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Mar 02, 2013 at 09:47:23PM -0800, Florian Friesdorf wrote:

> `nix-env (Nix) 1.5.1`
> 
> The following does not work anymore:
> 
> ```
> % nix-env -iA nixos.pkgs.someattr -I dev/nixos
> % NIX_PATH=dev/nixos nix-env -iA nixos.pkgs.someattr
> ```
> 
> In `dev/nixos` I have checkouts of `nixos` and `nixpkgs`.

nix-env uses ~/.nix-defexpr, not NIX_PATH. I don't think it ever looked at
NIX_PATH.

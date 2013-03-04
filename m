From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env ignores NIX_PATH and -I
Date: Mon, 04 Mar 2013 08:57:45 +0000
Message-ID: <352.c14370382@nixpkgs.nixlore.dev>
In-Reply-To: <352@nixpkgs.nixlore.dev>
References: <352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352#issuecomment-14370382
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Mar 04, 2013 at 12:54:38AM -0800, Florian Friesdorf wrote:

> Thx. I solved it now with a symlink in ~/.nix-defexpr
>
> Still confused what cli argument I used. It feels that nixos-rebuild, nix-build and nix-env should accept and listen to the same parameters for the same things.

You can achieve that, if you remove anything at ~/.nix-defexpr, and then you
create a single file "nixpkgs_path" containing only this line:
import <nixpkgs>

Regards,
Lluís.

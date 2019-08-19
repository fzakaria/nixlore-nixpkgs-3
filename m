From: "Huddo121" <Huddo121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add bs-platform
Date: Mon, 19 Aug 2019 12:55:38 +0000
Message-ID: <66914.c522560857@nixpkgs.nixlore.dev>
In-Reply-To: <66914@nixpkgs.nixlore.dev>
References: <66914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66914#issuecomment-522560857
X-GitHub-Login: Huddo121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, running nix-shell with a file like the following seems to work so maybe I am being a bit of a numpty with my `nix-shell` command from above.

```
let
  pkgs = import (/Users/mhudson/Development/nixpkgs) {};
in
with pkgs;
mkShell {
  buildInputs = [ nodejs yarn nodePackages.bs-platform ];
}
```

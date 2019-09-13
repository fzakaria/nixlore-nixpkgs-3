From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Fri, 13 Sep 2019 02:11:04 +0000
Message-ID: <68620.c531072451@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-531072451
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those derivations would not be listed by `nix-env`. Which makes me wonder how does `nix-env` which attributes are packages and which are not.

It looks like `recurseForDerivations` is used by `nix-env` to traverse nested atribute sets:

https://github.com/NixOS/nixpkgs/blob/83aa6f5d7f540a088e79941e103bd85a2f0114afP/pkgs/top-level/all-packages.nix#L67

And things like `auto-patchelf-hook` are not filtered out. Weirdly, Repology [ignores it](https://repology.org/projects/?search=auto-patchelf-hook), even though I did not see any relevant ignore rule.

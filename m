From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Mon, 03 Feb 2020 19:08:40 +0000
Message-ID: <79068.c581567921@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581567921
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TerryCavanagh The license only applies to the binaries, right? That would make this hack of adding a zip file comment to the Make & Play `data.zip` so it has a different hash allowed. That's necessary because Nix treats files with the same name and hash as being _the same file_, so there's otherwise no way to distribute the Make & Play `data.zip` without also distributing the full game's `data.zip`. As a demonstration of this problem:
> 
> ```shell
> nix-env -iA nixos.vvvvvvFull # errors, no data.zip
> nix-env -iA nixos.vvvvvv # downloads binaries and data.zip
> nix-env -iA nixos.vvvvvvFull # succeeds, downloads binaries and uses data.zip already on system
> ```
> 
> Adding a zip file comment while downloading `data.zip` would cause it to have a different hash, solving this problem. This clause is worrying me:
> 
> > Altered source/binary versions must be plainly marked as such, and must not be misrepresented as being the original software.

I don't think modifying data.zip at all is allowed. Possibly needs an exception from Terry.

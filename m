From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount /nix/store in /tmp/nix/store by default, make nix closures deployable without root
Date: Thu, 06 Feb 2014 11:26:34 +0000
Message-ID: <1605.c34314314@nixpkgs.nixlore.dev>
In-Reply-To: <1605@nixpkgs.nixlore.dev>
References: <1605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1605#issuecomment-34314314
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining more clearly / in detail at https://github.com/NixOS/nix/issues/16#issuecomment-34300515. I was being dull a bit, but now I'm fairly sure I understand you. Biggest issues I see:
- Even much greater breaking of FHS and similar standards than now.
- Non-nixos: if /tmp and $HOME (i.e. the temporary and persistent storages of nix store) are on different partitions, then there is a problem. Note that it's by no way uncommon setup. If just symlinking didn't cause issues, it could be OK, but I fear that many programs do things like symlink expansion. Otherwise one has to copy the whole nix store, potentially on every reboot...

Can you elaborate on experiences with fakechroot?

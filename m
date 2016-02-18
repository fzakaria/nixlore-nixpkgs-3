From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Thu, 18 Feb 2016 15:24:35 +0000
Message-ID: <12353.c185773150@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-185773150
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you don't specify `-f`, it should take `~/.nix-defexpr` and you can have multiple old channels in there. (It considers a union of them and such a high version should always win.)

You can still `nix-env -f '<nixpkgs>' -u ...`

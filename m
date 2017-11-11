From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson produces incorrect rpath for local libraries
Date: Sat, 11 Nov 2017 09:05:41 +0000
Message-ID: <31222.c343651037@nixpkgs.nixlore.dev>
In-Reply-To: <31222@nixpkgs.nixlore.dev>
References: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-343651037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, the whole X business is to ensure the `RPATH` is not contaminated with the `install_rpath` but I do not see what harm it could do – on Nix, the `install_rpaths` will not exist in the file system (nix store) yet, and for other systems, even if they were there (if this was upstreamed, we can expect paths like `/usr/local/lib/deja-dup`) the `$ORIGIN` paths will precede the `install_rpath`.

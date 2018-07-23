From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: add missing dependency on 'file'
Date: Mon, 23 Jul 2018 20:31:47 +0000
Message-ID: <43985.c407191315@nixpkgs.nixlore.dev>
In-Reply-To: <43985@nixpkgs.nixlore.dev>
References: <43985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43985#issuecomment-407191315
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it seems to be only used there https://github.com/wofr06/lesspipe/blob/lesspipe/lesspipe.sh#L50,
you could create a simple patch that replaces `file` and `tput` there with the help of `substituteAll`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/flatpak-builder/default.nix#L78 https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/flatpak-builder/fix-paths.patch

This is more robust on updates then just using sed.

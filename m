From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: principial linking problems when putting static and dynamic libraries into different directories
Date: Sun, 10 Jan 2016 08:35:45 +0000
Message-ID: <12085.c170326026@nixpkgs.nixlore.dev>
In-Reply-To: <12085@nixpkgs.nixlore.dev>
References: <12085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12085#issuecomment-170326026
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the code in `ld` seems far messier than our nix's c++, for example. I'm giving up on that for now.

As long as people don't mess with default flags or search order, the dynamic ones come first in `-L` arguments (at least for `gcc`) and there's no problem. Even forcing static libs works, e.g. just by `-static-libstdc++`, because it rejects any dynamic libs while searching and finds static ones in further search paths.

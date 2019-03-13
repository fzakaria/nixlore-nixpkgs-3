From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup hook of gobject-introspection in nativeBuildInputs does not run with strictDeps
Date: Wed, 13 Mar 2019 19:21:44 +0000
Message-ID: <56943.c472568643@nixpkgs.nixlore.dev>
In-Reply-To: <56943@nixpkgs.nixlore.dev>
References: <56943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-472568643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After [discussion on IRC](https://logs.nix.samueldr.com/nixos-dev/2019-03-13#1552504560-1552486051;) we have decided to move `make_gobject_introspection_find_gir_files` and `giDiscoverSelf` into a separated setup hook and to add `make_gobject_introspection_find_gir_files` to `$targetOffset`.

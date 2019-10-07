From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.{qtwebengine, qtwebkit}: fix -Wno-class-memaccess warning for clang
Date: Mon, 07 Oct 2019 01:48:41 +0000
Message-ID: <70544.c538813284@nixpkgs.nixlore.dev>
In-Reply-To: <70544@nixpkgs.nixlore.dev>
References: <70544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70544#issuecomment-538813284
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace: I tried it with `nix-build -v -E 'with import <nixpkgs> {}; (lib.overrideDerivation pkgs.qt5.qtwebkit (oldAttrs: { stdenv = pkgs.clangStdenv; }))'`

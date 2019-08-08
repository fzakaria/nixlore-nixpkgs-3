From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: use qt5's mkDerivation
Date: Thu, 08 Aug 2019 12:48:52 +0000
Message-ID: <66324.r272546251@nixpkgs.nixlore.dev>
In-Reply-To: <66324@nixpkgs.nixlore.dev>
References: <66324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66324#pullrequestreview-272546251
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is because the executable is a bash script and `wrapQtAppsHook` only wraps ELF headers.

You should use `wrapQtApp $out/bin/notepadqq` in `preFixup`.

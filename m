From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: sky: 2.1.7369 -> 2.1.7520
Date: Sat, 02 May 2020 00:35:21 +0000
Message-ID: <85381.c622631820@nixpkgs.nixlore.dev>
In-Reply-To: <85381@nixpkgs.nixlore.dev>
References: <85381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85381#issuecomment-622631820
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things:

1. forget about the manual patching using patchelf, just use `autoPatchelfHook`
2. qt5.mkDerivation is for building from source, so use qt.wrapQtAppsHook instead (you don't have to manually patch the files if they are in the right place)
3. see if you can get rid of the vendored libraries if the ones we carry in nixpkgs work in their stead


On a separate note - I have customers who insist on using sfb/teams - I just run it in chrome, which is an awful lot better than spending time getting non-built-from-source stuff working on nixpkgs.

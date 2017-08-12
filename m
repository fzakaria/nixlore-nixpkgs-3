From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Sat, 12 Aug 2017 14:09:15 +0000
Message-ID: <28160.c321983559@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-321983559
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does crossSystem translate to buildPlatform, hostPlatform and targetPlatform?

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/cross/default.nix. This adds two additional bootstrapping stages, the first of which changes just the target platform, and the second of which also changes the host platform.

If you have any suggestions on how I could make the docs clearer, I'd love to hear them!

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: handle emulatedSystems
Date: Sun, 12 May 2019 19:16:19 +0000
Message-ID: <61257.c491621404@nixpkgs.nixlore.dev>
In-Reply-To: <61257@nixpkgs.nixlore.dev>
References: <61257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61257#issuecomment-491621404
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not 100% sure how this would work, how are the interpreters specified?

The interpreter comes from hostPlatform.emulator, which is used for a few build systems that need a native interpreter:

https://github.com/NixOS/nixpkgs/pull/58504/files#diff-036410e9211b4336186fc613f7200b12R6372

defined in 

https://github.com/NixOS/nixpkgs/blob/8e4df4840ed3427fb84190e25d2c357740ff028b/lib/systems/default.nix#L94-L120

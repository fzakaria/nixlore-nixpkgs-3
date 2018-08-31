From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: add support for frameworks
Date: Fri, 31 Aug 2018 03:34:11 +0000
Message-ID: <41914.c417541517@nixpkgs.nixlore.dev>
In-Reply-To: <41914@nixpkgs.nixlore.dev>
References: <41914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41914#issuecomment-417541517
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't necessary per se, I wrote in the workaround in the Bazel derivation: https://github.com/NixOS/nixpkgs/blob/16b3217148b02ad5a2149b500dbfcfa08d7b46d7/pkgs/development/tools/build-managers/bazel/default.nix#L92

It just would be better to not need this, since bintools already handles libraries on its own, it should do the same for frameworks.

I think the reason it's the only derivation that requires this is that it doesn't pass on compiler flags to the linker.

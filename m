From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 12:08:10 +0000
Message-ID: <596488.c8184953110@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8184953110
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229120810.jZn2a34LffRhtD8wwfuUbE-ywEhIbcAgouTCbKA7KTQ@z>

> but it also splits the inputs, CMake flags, ninja target and preConfigure per platform.
>
> I fear that putting both in one package would just pollute the fex derivation with conditionals.

True, but, the rest of the build process is the same. Other than those conditionals there's no difference, it's the same derivation. Plus again I think it's better in the long run to have one place to update the source rather than two, no? Idk, my main reservation against a separate derivation is two sources to update, which could be solved by inheriting fex's src, but also I don't like the duplicated build logic and symlinkJoin depending on the platform. Wine derivation doesn't even use that symlinkJoin, it just uses the DLLs directly from pkgsCross. Idk

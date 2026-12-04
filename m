From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Fri, 04 Dec 2026 15:53:39 +0000
Message-ID: <596488.c7416569645@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7416569645
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204155339.5VKTetDVHcaWBmsOkRVpbutmAZZIHj3SI7nmQy0cF7I@z>

> Nice, thanks for going down that rabbit hole! With ARM64EC and MinGW LLVM fixed, the community can also get started on building DXMT 0.81 within Nixpkgs.

DXMT was packaged already, but it was dropped when x86_64-darwin support was dropped. Pinging @Feyorsh.

> LLVM 23 also matters for another reason, as in [here](https://github.com/fractuscontext/wine-darwin-nix/blob/main/docs/secur32-clang-debugging.md)
> 
> I'll clean up fex-dlls if Clang 21 + LLVM 23 combo works

My testing was done with LLVM 23 since I’m also checking for (and fixing) breakage due to the upgrade. Hopefully, https://github.com/NixOS/nixpkgs/pull/562683 is merged soon.

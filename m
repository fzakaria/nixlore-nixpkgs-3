From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 12:34:44 +0000
Message-ID: <596488.c8185638534@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8185638534
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229123444.XEi3cj5b6HcNEj4slzI9UcQOB4HjIbePZ4-3eId08jE@z>

> Also the name "fex-dlls" is weird in general. It's the DLLs output of fex, which really sounds like it belongs on the main derivation

@andre4ik3 I agree that it is a weird name. The only thing I was thinking about is that `fex` is the Linux emulator, and `fex-dlls` is a Wine component that happens to be built from the same source. 

One of my rationale to keep the versions/packages independent is that a `fex` update for Linux can't break Wine, e.g. in FEX 26.12 crashed Wine on macOS (https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7591685578) until https://github.com/FEX-Emu/FEX/pull/6230

Anyway, it depends on how does @reckenrode's https://github.com/NixOS/nixpkgs/pull/596152 want to import the packages

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waf: Added support for optional extra tools
Date: Thu, 13 Jun 2019 16:18:33 +0000
Message-ID: <63042.c501773303@nixpkgs.nixlore.dev>
In-Reply-To: <63042@nixpkgs.nixlore.dev>
References: <63042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63042#issuecomment-501773303
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed. And I wouldn't be able to propose a subset of tools to include either (I only know of the ones we use).

Let's abandon this idea for now. Those can be added later if needed.

> That would be nice. Is it that straightforward? (I haven't dug into what `makeSetupHook` does)

It should be very simple. Just copy the definition of `wafHook` from all-packages to a separate nix file in waf directory, add the function header (something like `{ makeSetupHook, waf }:`) on top, use `callPackage` to include the definition from the nix file.

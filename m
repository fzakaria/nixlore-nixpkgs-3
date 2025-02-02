From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ease the use of `perf probe`
Date: Sun, 02 Feb 2025 11:03:51 +0000
Message-ID: <66924.c2629346737@nixpkgs.nixlore.dev>
In-Reply-To: <66924@nixpkgs.nixlore.dev>
References: <66924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66924#issuecomment-2629346737
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this @krzysiek4321!

To be honest, I'd like for our perf to work well on NixOS and non-NixOS Linux, but with the `substituteInplace` patching only one of the two will be supported. Did you consider adding proper patches to find paths to the required files at runtime?

You could also take a look at how something similar is done with `gdb` and the `enableDebugInfo` NixOS option. Ideally we can make the interface consistent.

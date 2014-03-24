From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 16:23:41 +0000
Message-ID: <2020.c38465656@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38465656
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 Freetype has a page dedicated to this:
http://www.freetype.org/patents.html

The subpixel rendering code in Freetype uses color filter technology that the authors believe is encumbered by the Microsoft ClearType patent. This is the code enabled by Infinality. It is also the exact same code enabled if `useEncumberedCode = true` here.

The NixOS wiki has a page describing how to use a patched Freetype without rebuilding everything: https://nixos.org/wiki/How_to_enable_subpixel_rendering_in_freetype
The instructions were designed for `useEncumberedCode` only, but you can do the same with `useInfinality` also.

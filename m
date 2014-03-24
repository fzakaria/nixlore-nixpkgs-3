From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 22:43:30 +0000
Message-ID: <2020.c38510846@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38510846
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't trying to say that Infinality doesn't add new filtering algorithms. (I realize now that's how it came out.) Infinality's filters are all _in addition_ to the encumbered subpixel color filter that comes with Freetype. Infinality doesn't replace the encumbered filter. In fact, the patch intentionally enables it.

It's pretty easy to figure out where the encumbered filter is by grepping for `FT_CONFIG_OPTION_SUBPIXEL_RENDERING`. There are primarily two blocks of code where it appears; once where the color filter is defined (in `src/base/ftlcdfil.c`) and once in the renderer where it is used (in `src/smooth/ftsmooth.c`). You can see from the link you posted that the Infinality patch does nothing in either of those places to replace the encumbered filter.

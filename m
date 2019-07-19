From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv cannot be built with keepDebugInfo
Date: Fri, 19 Jul 2019 10:56:16 +0000
Message-ID: <64980.c513186769@nixpkgs.nixlore.dev>
In-Reply-To: <64980@nixpkgs.nixlore.dev>
References: <64980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64980#issuecomment-513186769
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've git bisected to find the culprit. It's apparently 505e94256ef247dc5425068304583f8dc1b2064a by @vcunat.

I don't have a very good understanding of what's going on here. Presumably either the fix is to add more stuff to `allowedRequisites` if not stripping, or there's a deeper problem with inappropriate dependencies being retained somehow.

From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 11:33:07 +0000
Message-ID: <26951.c311940063@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311940063
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I think the reasonable way to solve this is to document something like you suggest for now, *but* at the same time accept patches to remove this limitation.

So, the manual could contain something like "NixOS currently supports `<regex>` for the nix store path, but we intend to widen this to be any string (although, you probably shouldn't hold your breath)". This way users know what they can do *now*, and not quoting $out is also resolved.

For example, we could have a review rule where you cannot say "$out is not quoted", but at the same time allow the opening of PRs fixing such problems in reasonable chunks at a time.

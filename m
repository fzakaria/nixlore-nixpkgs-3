From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 27 Nov 2015 19:07:41 +0000
Message-ID: <11156.c160190886@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-160190886
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one extra thought - would it be possible to avoid the expensive filesystem diffing in some cases, for example if the final layer only changed the 'config' attribute, and didn't introduce any new deps? currently it's a little painful to play around with, since changing an exposed port or a command line flag is a minute+ operation

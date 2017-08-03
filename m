From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Record failures in published channels?
Date: Thu, 03 Aug 2017 17:10:13 +0000
Message-ID: <27904.c320032024@nixpkgs.nixlore.dev>
In-Reply-To: <27904@nixpkgs.nixlore.dev>
References: <27904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27904#issuecomment-320032024
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One approach might be to set up on-the-fly `meta.broken` overlays somehow, so that `meta.broken` gets merged with some JSON file produced by Hydra describing whether builds succeed or not. Or `meta.platforms` since that would account for different platforms succeeding or failing.

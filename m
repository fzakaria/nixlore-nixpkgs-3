From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Factorio alpha hash on master appears to be wrong.
Date: Sun, 16 Jul 2017 11:51:29 +0000
Message-ID: <27411.c315604010@nixpkgs.nixlore.dev>
In-Reply-To: <27411@nixpkgs.nixlore.dev>
References: <27411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27411#issuecomment-315604010
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the file was just 404 upstream. Maybe they removed it because it was buggy/unstable. In any case, the fetch code needs to be revised because it does not handle 404 appropriately, like the basic fetchurl does. I will make a separate PR for that in the future. For now, I'll just bump to the available 0.15.30.

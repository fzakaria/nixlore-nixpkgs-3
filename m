From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus not found by fontconfig in 18.03
Date: Mon, 16 Apr 2018 22:13:12 +0000
Message-ID: <38017.c381767034@nixpkgs.nixlore.dev>
In-Reply-To: <38017@nixpkgs.nixlore.dev>
References: <38017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38017#issuecomment-381767034
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# There's a fix!
Nuking `~/.cache/fontconfig` fixed the issue for me. I'm guessing a GC following the update to 18.03 invalidated the path to [an intermediate reference to] terminus and fontconfig silently fell back on another font instead of reporting the error.

To prevent this issue from recurring in the future, fontconfig could be fixed to drop a cache that contains invalid data, or perhaps we could somehow force all user-specific caches to be dropped.

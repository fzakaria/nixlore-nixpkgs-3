From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Fri, 09 Aug 2019 12:30:51 +0000
Message-ID: <66249.c519900403@nixpkgs.nixlore.dev>
In-Reply-To: <66249@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#issuecomment-519900403
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you change the description to just?
"Modern, statically-typed purely functional language"

It appears you've intersected two of them, and it seems like a lot of adjectives.

And I don't think we should use whitespace between the `meta` attributes.

Lastly, it fails to build on NixOS because of missing dependencies
```
libz.so.1 -> not found!
libtinfo.so.5 -> not found!
libgmp.so.10 -> not found!
```

so you need
* `zlib`
* `ncurses`
* `gpm`

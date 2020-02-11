From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: build static and dynamic libs separately
Date: Tue, 11 Feb 2020 16:27:45 +0000
Message-ID: <79810.c584721687@nixpkgs.nixlore.dev>
In-Reply-To: <79810@nixpkgs.nixlore.dev>
References: <79810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79810#issuecomment-584721687
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, "half closure size" is nice, but means something very different at 200kb and 200mb. Adding flags makes the feature discoverability of most expressions much more poor in my experience because now I have to go ruffle through the source code, and have to start adding overrides to everything to make the changes apply. That's not the end of the world but it is what it is.

Frankly, I don't think this is actually important at all -- and is mostly an annoying obstacle in the way of using lmdb statically in my cases. Anyone who simply passes `-llmdb` should (IIRC) get the dynamically linked version. Other users can link statically by referencing `liblmdb.a` directly (e.g. `LMDB_LIB_DIR=${lmdb.lib}` in your expression and go from there).

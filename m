From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab cache directory
Date: Fri, 17 Feb 2017 07:45:31 +0000
Message-ID: <19828.c280578407@nixpkgs.nixlore.dev>
In-Reply-To: <19828@nixpkgs.nixlore.dev>
References: <19828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19828#issuecomment-280578407
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I couldn't stop digging :D 

The file seems to be touched for garbage collection purposes: https://github.com/rails/sprockets/commit/5a43ec169dbbdf35283a586603e8779f7ab05b06

In the [find_caches](https://github.com/rails/sprockets/blob/02814b286684202c3aeca5095e0aedcf9fb2c604/lib/sprockets/cache/file_store.rb#L147..L155) method the cache files are collected and sorted by their mtime, then in [gc!](https://github.com/rails/sprockets/blob/02814b286684202c3aeca5095e0aedcf9fb2c604/lib/sprockets/cache/file_store.rb#L178..L200) a part of them (exceeding some maximum number of cache files) is deleted. Maybe we should refrain from patching the sprockets gem then and ensure the cache dir is writable instead.

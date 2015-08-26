From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce default value for "binary-caches-parallel-connections" from 150 to 40
Date: Wed, 26 Aug 2015 10:42:41 +0000
Message-ID: <9453.c134941548@nixpkgs.nixlore.dev>
In-Reply-To: <9453@nixpkgs.nixlore.dev>
References: <9453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9453#issuecomment-134941548
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my firefox, `network.http.max-persistent-connections-per-server` is set to 6; I think that would be a more appropriate comparison.

Note that as far as I can tell, this only affects checking for the existence of `.nar` files on the binary caches -- the actual package download is performed using `curl`, which shouldn't open as many concurrent connections. I could be wrong about this though.

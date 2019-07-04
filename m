From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb: duplicating binary files in client and server packages
Date: Thu, 04 Jul 2019 14:21:14 +0000
Message-ID: <63723.c508499449@nixpkgs.nixlore.dev>
In-Reply-To: <63723@nixpkgs.nixlore.dev>
References: <63723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63723#issuecomment-508499449
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, is there a reason _not_ to make the client a dependency of the server? The only dependencies the client has that the server doesn't are `openssl` and `zlib` which any server should have (via openssh). How much space is saved by removing the client binaries?

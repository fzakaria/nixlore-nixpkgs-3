From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: init at 1.15.2
Date: Wed, 07 Aug 2019 13:54:25 +0000
Message-ID: <65764.r271978615@nixpkgs.nixlore.dev>
In-Reply-To: <65764@nixpkgs.nixlore.dev>
References: <65764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65764#pullrequestreview-271978615
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

along with the above patch, can you unpack the archive and run `ldd` on the executables?
Anything that's `not found` should be a library in `buildInputs`. After inspection there's several here (like `hunspell`) that we don't need.

After that we can merge.

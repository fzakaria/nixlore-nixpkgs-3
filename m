From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Tue, 25 Jul 2023 14:06:07 +0000
Message-ID: <49862.c1649913780@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1649913780
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remade the chunk of this that touches `sourceRoot`s into a noop #245388, it also does it in a cleaner way: `sourceRoot = "${src.name}/subdir";` instead of `setSourceRoot = "sourceRoot=$(echo */subdir)";` and similarly for others.

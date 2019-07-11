From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Thu, 11 Jul 2019 12:14:31 +0000
Message-ID: <64614.r260653221@nixpkgs.nixlore.dev>
In-Reply-To: <64614@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#pullrequestreview-260653221
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm generating a different `deps.nix` locally.

The process I've done to do this was
1. checkout `gocryptfs` repo locally
2. `$ git checkout v1.7`
3. `$ dep2nix`

Here's a gist of the [diff](https://gist.github.com/worldofpeace/99ef1009a3bb48ef8c185bbfa6f870e0)

---

Additionally the build fails on `darwin`.
This patch upstream should fix this https://github.com/rfjakob/gocryptfs/commit/b1468a732fa26550f2a6f8a21cc7bd47b65a8c96 (please use `fetchpatch` in `patches`)

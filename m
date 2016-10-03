From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Mon, 03 Oct 2016 12:36:05 +0000
Message-ID: <17933.c251094838@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-251094838
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks mostly good to me. One question is -- with what umask does `generateConf` write the file? It should be written with 077. If it's readable by the world, this is bad, since it contains private key material.

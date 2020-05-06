From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Wed, 06 May 2020 00:40:25 +0000
Message-ID: <86957.c624381049@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#issuecomment-624381049
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should just be patched upstream - I have a temporary patch at https://termbin.com/5t4z, but validation is beyond my willingness, since this project doesn't use go modules, and go test didn't work for me on a normal clone. If you get the upstream project to use go modules, I promise to run the tests on my patch and fix anything that breaks :)

With regards to this breaking on 1.14, I think the solution here is to make sure we run the tests as part of hydra build + make sure there is a test which covers this :D Let me know if you need advice, I haven't dug into this closely, but many packages (including go 1.14) have tests which run inside hydra.

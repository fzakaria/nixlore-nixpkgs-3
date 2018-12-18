From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-google-auth: use python36 (#52445)
Date: Tue, 18 Dec 2018 15:54:20 +0000
Message-ID: <52470.c448269123@nixpkgs.nixlore.dev>
In-Reply-To: <52470@nixpkgs.nixlore.dev>
References: <52470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52470#issuecomment-448269123
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's happening here is that [`keyring` wants `secretstorage 2.x.x` when python is older than 3.5](https://github.com/jaraco/keyring/blob/1b8ab570b2b392f253d004bf325c7e6013d40f95/setup.cfg#L38).
python 3.5 is a requirement for  `secretstorage 3.x.x`.

Since we can't mix another version of `secretstorage` into nixpkgs, this is the appropriate fix :+1:

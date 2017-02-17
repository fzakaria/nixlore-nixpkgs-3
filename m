From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Fri, 17 Feb 2017 23:02:39 +0000
Message-ID: <22634.c280790388@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-280790388
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a version using a systemd service instead of an activation script for old dhparams cleanup. Is this looking all good now? :)

(edit: oh, and I had forgotten that one may change the size of DH params from 512 bits to 1512 bits, which would not have been reflected by the module, now the parenthesis are included in the openssl match so it should be OK, even though a very rare occurrence)

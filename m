From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line in nix-shell
Date: Tue, 16 Jun 2020 16:22:06 +0000
Message-ID: <82732.c644868352@nixpkgs.nixlore.dev>
In-Reply-To: <82732@nixpkgs.nixlore.dev>
References: <82732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82732#issuecomment-644868352
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm looking into it some more, I don't think this is fixable without breaking extension support, since those need to be installed into the /share directory.

So the alternative is that you link postgres's /share directory into your env, or provide the -L flag

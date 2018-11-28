From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql parallel builds fail on Darwin
Date: Wed, 28 Nov 2018 00:36:51 +0000
Message-ID: <51093.c442273332@nixpkgs.nixlore.dev>
In-Reply-To: <51093@nixpkgs.nixlore.dev>
References: <51093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51093#issuecomment-442273332
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth my guess is that it's trying to open a file that hasn't been created yet, because of a incorrect dependency graph – if that were the case, would make sense that disabling parallel building would fix it.

> can't open file: libpgtypes.a (No such file or directory)

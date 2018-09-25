From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 04:43:46 +0000
Message-ID: <34409.c424205515@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-424205515
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution, however:

IMHO this makes the module less readable overall, because it adds another way to handle the backslashes. Ideally we might want to get rid of all that nested antiquotation and either use an attribute set or list to build those arguments.

Apart from that, the commit message provides no detail whatsoever about *why* you did certain things. Unfortunately it already got merged, so I'd suggest to provide more details for commits containing substantial changes in the future :-) Ideally there should be one commit for each logical step.

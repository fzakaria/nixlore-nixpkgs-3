From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 10 Jan 2019 11:06:00 +0000
Message-ID: <53261.c453057751@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#issuecomment-453057751
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be ok to take ledger and hledger as arguments, but check if they are non-null before adding them to the dependency list? Then the user could opt against either by overriding e.g.
`pkgs.ledger-autosync.override { ledger = null; }` or just override the dependency itself.

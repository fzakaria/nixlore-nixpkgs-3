From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pg_journal: init at 0.2.0 & fixed some PostgreSQL plugins related issues
Date: Fri, 03 Aug 2018 17:11:34 +0000
Message-ID: <44379.c410318092@nixpkgs.nixlore.dev>
In-Reply-To: <44379@nixpkgs.nixlore.dev>
References: <44379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44379#issuecomment-410318092
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice it's probably best to rebase my work on your #38698 right?

* This commit can probably be dropped since you now have `postgresqlPackages`:
[postgresql: override every plugin with the configured postgresql package](https://github.com/NixOS/nixpkgs/pull/44379/commits/e0c8246170e5cbde37b23bc9557c11970e729ffa)

* You don't seem to be doing what I'm doing in
[postgresql: always create the bin directory in the postgresql-and-plugins derivation]( https://github.com/NixOS/nixpkgs/pull/44379/commits/062d8e9d8f66a677ef83766f71d75d260ee718ec) which fixes https://github.com/NixOS/nixpkgs/issues/22653 so this probably needs to be kept.

* [pg_journal: init at 0.2.0](https://github.com/NixOS/nixpkgs/pull/44379/commits/305398534d231545e56cb2a5e9e8e5de7afbdf79) can just be integrated in your new `pkgs/servers/sql/postgresql/ext` directory.

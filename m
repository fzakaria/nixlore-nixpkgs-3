From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: dont warn loaOf for home-manager namespace
Date: Mon, 13 Jan 2020 21:32:13 +0000
Message-ID: <77575.c573880874@nixpkgs.nixlore.dev>
In-Reply-To: <77575@nixpkgs.nixlore.dev>
References: <77575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77575#issuecomment-573880874
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All internal use of the list form of `home.file` should be removed from HM now. I'm not particularly concerned about the warning imprecision and instead rely on people carefully reading the release notes. I'll reconsider if I get many support requests 🙂

For the SSH hosts option I will have to ponder a bit. Most likely I'll try to figure out some nice way to introduce a `dagOf` option type since that is semantically the best for the option and it could possibly be made to be compatible with values of the attribute set type.

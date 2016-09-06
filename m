From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: @handle in lib/maintainers.nix must be a github username
Date: Tue, 06 Sep 2016 10:00:29 +0000
Message-ID: <18352.c244905440@nixpkgs.nixlore.dev>
In-Reply-To: <18352@nixpkgs.nixlore.dev>
References: <18352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18352#issuecomment-244905440
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So maintainers.nix can be either:

`foo = "bar@example.com"`: github username `foo`, email `bar@example.com`
`foo = { email = "bar@example.com"; github = "baz"; }`: github username `baz`, email `bar@example.com`
`foo = { email = "bar@example.com"; github = null; }`: No github username, email `bar@example.com`

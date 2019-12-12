From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Thu, 12 Dec 2019 13:26:35 +0000
Message-ID: <75527.c565005929@nixpkgs.nixlore.dev>
In-Reply-To: <75527@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#issuecomment-565005929
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything works as expected now. To test it locally:

```
nix-env -iA postgresql hasura-graphql-engine hasura-cli
mkdir -p postgres
initdb -D $PWD/hasuradb -A md5 -U root -W
postgres -D $PWD/hasuradb -k $PWD
createdb -h localhost hasura
graphql-engine --database-url=postgres://root:pass@localhost:5432/hasura serve
hasura console
```

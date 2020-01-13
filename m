From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: dont warn loaOf for home-manager namespace
Date: Mon, 13 Jan 2020 21:58:02 +0000
Message-ID: <77575.c573891505@nixpkgs.nixlore.dev>
In-Reply-To: <77575@nixpkgs.nixlore.dev>
References: <77575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77575#issuecomment-573891505
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `dagOf` could still be sub-type of `attrsOf`:

```nix
{
  a = { arrows = [ "b" "c" "d" "e" ]; };
  b = { arrows = [ "c" ]; };
  c = { arrows = [ "d" "e" ]; };
  d = { arrows = [ "e" ]; };
  e = { arrows = [ ]; };
}
```

[![DAG](https://upload.wikimedia.org/wikipedia/commons/f/fe/Tred-G.svg)](https://commons.wikimedia.org/wiki/File:Tred-G.svg)

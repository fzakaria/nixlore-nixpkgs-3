From: "yegle" <yegle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Tue, 30 Jan 2018 00:12:46 +0000
Message-ID: <34308.c361431632@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-361431632
X-GitHub-Login: yegle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was actually asking an [XY problem](https://meta.stackexchange.com/questions/66377/what-is-the-xy-problem). The actual problem I have is that weechat cannot find aspell dicttionaries: `/aspell listdicts` gave empty result.

I was using the following `shell.nix` file:
```
with import <nixpkgs> {};

let
  aspell_with_dict = aspellWithDicts(ps: [ps.en]);
in
stdenv.mkDerivation rec {
  name = "my-shell";
  env = buildEnv {
    name = name;
    paths = buildInputs;
  };
  buildInputs = [
    aspell_with_dict
    weechat
    python
  ];
}
```

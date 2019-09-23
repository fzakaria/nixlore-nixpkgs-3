From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Mon, 23 Sep 2019 02:06:30 +0000
Message-ID: <61867.c533941147@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-533941147
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. Just saw that I'm on 19.09:
```
- system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(louis): `"nixpkgs-19.09pre174594.0c0954781e2"`
 - nixpkgs: `/Users/louis/.nix-defexpr/channels/nixpkgs`
```
Still, that is what I observed and I  fixed it by  using ocaml-4.0.5  instead of camp-4.0.6.

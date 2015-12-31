From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Thu, 31 Dec 2015 16:18:55 +0000
Message-ID: <11863.c168215953@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-168215953
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin there is `CoreServices` as `builtInputs` in https://github.com/NixOS/nixpkgs/blob/4212d8facbf0bed9490f96789b48c31440164852/pkgs/servers/sql/mariadb/default.nix#L23

when i add `frameworks.CoreServices` i get an error:

```
error: undefined variable ‘frameworks’
```

also, when trying to install mariadb again from current unstable channel, i get:

```
error: Package ‘lz4-131’ in ‘/nix/store/p22xjn6s4q2kranl40aj3byrxcffgjda-nixpkgs-16.03pre74367.4f3d769/nixpkgs/pkgs/tools/compression/lz4/default.nix:25’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

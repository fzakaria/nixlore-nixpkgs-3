From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 07:52:19 +0000
Message-ID: <45630.c416020945@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416020945
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `buildGoPackage` with go overridden to this go version and when running it in a nix-shell to try and build something, it replies with:

```
go: cannot use modules with build cache disabled
```

This is because the `$GOCACHE` is `off` inside the `nix-shell`.

Furthermore this is the `$GOPATH`:

```
/nix/store/wmhb04kda7jqzh4jgn94fva8v8iksci6-go-1.11/share/go:/nix/store/wmhb04kda7jqzh4jgn94fva8v8iksci6-go-1.11/share/go:/nix/store/wmhb04kda7jqzh4jgn94fva8v8iksci6-go-1.11/share/go:/nix/store/wmhb04kda7jqzh4jgn94fva8v8iksci6-go-1.11/share/go:/nix/store/wmhb04kda7jqzh4jgn94fva8v8iksci6-go-1.11/share/go:/nix/store/wmhb04kda7jqzh4jgn94fva8v8iksci6-go-1.11/share/go
```

I'm not sure why it's repeating the same path over and over again.

I think this means `buildGoPackage` for Go modules might have work differently.

To test:

```
{
  pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs/archive/86c4c0699aad5331da6950dfa0727d19ddc3ce09.tar.gz) {},
  goPath ? "go_1_11"
}:
  with pkgs;
  let
    go = lib.getAttrFromPath (lib.splitString "." goPath) pkgs;
    buildGoPackage = pkgs.buildGoPackage.override { go = go; };
  in
    buildGoPackage { ... };
```

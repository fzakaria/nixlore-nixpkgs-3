From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple layers docker images don't work
Date: Fri, 28 Jul 2017 10:50:33 +0000
Message-ID: <27632.c318622417@nixpkgs.nixlore.dev>
In-Reply-To: <27632@nixpkgs.nixlore.dev>
References: <27632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27632#issuecomment-318622417
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke docker builds for us

```
these derivations will be built:
  …
building path(s) ‘/nix/store/….tar.gz’
Unpacking base image...
rm: cannot remove 'image/f3f1075ae114c0d3fa3716c89529ce25beefe34d9cfca8fd67401541e93f4790.json': Permission denied
rm: cannot remove 'image/manifest.json': Permission denied
```

The config is trivial, we use `fromImage = busybox-docker;` and basically just serve static web content with `caddy`, nothing fancy.

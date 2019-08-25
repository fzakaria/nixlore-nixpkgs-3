From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Sun, 25 Aug 2019 20:01:36 +0000
Message-ID: <67392.c524659303@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-524659303
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, maybe only use builtins.parseDrvName to infer the binary name.
> 
> ```
> nix-repl> pkgs.lib.pkgBin pkgs.terraform.full 
> "/nix/store/44gjizfr1v5lf9yhq9jvhvynsk9j8g5i-terraform-0.11.14/bin/terraform-with-plugins"
> ```

When wouldn't they return the same thing?

```
nix-repl> builtins.parseDrvName terraform.full.name
{ name = "terraform-with-plugins"; version = "0.11.14"; }
```

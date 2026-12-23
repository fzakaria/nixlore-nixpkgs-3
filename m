From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Wed, 23 Dec 2026 14:57:45 +0000
Message-ID: <600487.c7997239258@nixpkgs.nixlore.dev>
In-Reply-To: <600487@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#issuecomment-7997239258
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
      # To add a warning, you can pass the partially applied `warn` function.
      # ```nix
      # use = lib.warn "Obsolete option `${opt.old}' is used. Use `${opt.to}' instead.";
      # ```
```
~ `doRename` documentation

this only works though if there is no default, because otherwise the old options also get the default of the new options

after trying some stuff out, I didn't find any way for it to still do what we want but still throw warnings for the old options
I think the easiest way to go forward is to use my existing solution, because I haven't found a way to use `doRename` / `mkRenamedOptionModule` and still throw warnings exactly  for the ones that get defined

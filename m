From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building wine now requires a custom gcc build
Date: Tue, 14 Jun 2016 22:13:22 +0000
Message-ID: <16235.c226032281@nixpkgs.nixlore.dev>
In-Reply-To: <16235@nixpkgs.nixlore.dev>
References: <16235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16235#issuecomment-226032281
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can call that and it's available from the binary cache:

```
nix-repl> :b overrideCC stdenv gcc49
these paths will be fetched (0.01 MiB download, 0.02 MiB unpacked):
  /nix/store/if6sd0fgd2798c8iskdblrvxsqx67d4v-stdenv
fetching path ‘/nix/store/if6sd0fgd2798c8iskdblrvxsqx67d4v-stdenv’...
```

That command produces a store path so I should be able to get that from the cache?

edit:
It was this command `overrideCC stdenv_32bit (wrapCCMulti gcc49)`, that is not availble from the cache.

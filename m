From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polysemy-plugin: Make plugin available to doctest
Date: Tue, 15 Oct 2019 04:41:15 +0000
Message-ID: <71164.c542033349@nixpkgs.nixlore.dev>
In-Reply-To: <71164@nixpkgs.nixlore.dev>
References: <71164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71164#issuecomment-542033349
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, adding to the doctest args:
```
  , "-package-db /nix/store/fa3n97826xlvbck75wgpsm7xc6crv966-ghc-8.6.5-with-packages/lib/ghc-8.6.5/package.conf.d" <- my packagedb for this drv
  , "-package polysemy"
```
I can then see polysemy with `:show packages`.

So I need to source a package-db with `polysemy-plugin` in it. Not sure how to do that at this stage.

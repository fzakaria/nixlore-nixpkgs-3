From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: add rouge to dependencies
Date: Sun, 23 Jun 2019 19:23:05 +0000
Message-ID: <63689.c504779474@nixpkgs.nixlore.dev>
In-Reply-To: <63689@nixpkgs.nixlore.dev>
References: <63689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63689#issuecomment-504779474
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I stumbled on it a few times - otherwise it fails on missing dependencies.

I've tried `rm gemset.nix && nix-shell --pure -p bundix --run 'bundix'` and it was enough to regenerate `gemset.nix`. The `rebuild-gemset.nix` is redundant here, just mention the command I've proposed in README.adoc.

> On a more global scale, adding it here costs little and gives users more choice what to use

Ok. I don't know Ruby packaging details, I'm curious how it behaves when I use `asciidoctor` and `rouge` in local Gemfile/gemset.nix. I _hope_ there will be no conflicts.

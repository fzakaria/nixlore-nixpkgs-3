From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: automatically generate modules documentation
Date: Sat, 30 Apr 2016 11:21:58 +0000
Message-ID: <15025.c215957192@nixpkgs.nixlore.dev>
In-Reply-To: <15025@nixpkgs.nixlore.dev>
References: <15025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15025#issuecomment-215957192
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes 

> […] there doesn't seem to be a real need to have meta in config anyway.

That I agree, but I do not want to add special attributes either.  special attributes tend to diverge and make the integration of modules as sub-modules harder, in general.

So my suggestion was only to have a trick in `unifyModuleSyntax` to forward the `meta` top-level attribute as a `config` option definition.  In which case we should probably also move the option declaration as part of the module system.  (hey who know, maybe one days we would have a full set of documentation for apache extensions too)

Thus, instead of doing a mkMerge in each module, we do it as part of the `unifyModuleSyntax`.

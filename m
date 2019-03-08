From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Fri, 08 Mar 2019 11:49:53 +0000
Message-ID: <44601.c470902688@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-470902688
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst regarding:

>  I'd like to have 2 variants: types.listSelector and types.attrsSelector

We could also reconsider https://github.com/NixOS/nixpkgs/pull/44626 which provides `functionTo` which is a generalisation of `selectorFunction`. With that we can have:

* `listSelector = xs: functionTo (listOf xs)` 
* `attrsSelector = attrs: functionTo (attrsOf attrs)`

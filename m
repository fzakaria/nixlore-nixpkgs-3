From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Wed, 26 Sep 2018 19:41:59 +0000
Message-ID: <47182.c424844445@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-424844445
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cache efficiency can be improved by moving the extracted content into a fixed output derivation (e.g. by replacing fetchurl with fetchzip with a custom postFetch script, as is common in fonts) and symlinking the content into the final openmp-dependent derivation.

Good idea! Couldn't we do that locally to avoid duplication in the local store without involving the binary cache?

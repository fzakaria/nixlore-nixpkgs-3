From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive 2019 .enc vs. pdftex.map inconsistency with ebgaramond
Date: Thu, 02 Jan 2020 16:51:18 +0000
Message-ID: <76826.c570267280@nixpkgs.nixlore.dev>
In-Reply-To: <76826@nixpkgs.nixlore.dev>
References: <76826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76826#issuecomment-570267280
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be happy to help formulate a patch here, but need handholding as to where to start looking how `pdftex.map` is generated.

All files are shipped as is, the only modification is done in the `combine` function [1]. I would first try commenting out the call to the updmap.

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/combine.nix

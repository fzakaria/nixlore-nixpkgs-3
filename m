From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 15:44:47 +0000
Message-ID: <56785.c469034978@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469034978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another common stumbling block example: the derivation overrode whole `patchPhase` and you want to e.g. extend `patches` list... which won't be used (same with `prePatch` and `postPatch`).  It's all about choosing idioms that compose better, but inexperienced nixers may often fail to realize that.

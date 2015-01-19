From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Optional tor static builds
Date: Mon, 19 Jan 2015 16:18:33 +0000
Message-ID: <4699.c70519734@nixpkgs.nixlore.dev>
In-Reply-To: <4699@nixpkgs.nixlore.dev>
References: <4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4699#issuecomment-70519734
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be better to solve this by a stdenv adapter which would also set `dontDisableStatic`, `--disable-dynamic` and perhaps `allowedReferences = [];`, etc. It should be doable by adding a hook to set such things. Then I imagine one might define version of whole `pkgs` (not evaluated by default) where the default stdenv would be replaced by this modified one.

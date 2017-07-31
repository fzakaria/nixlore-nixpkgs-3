From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 31 Jul 2017 20:40:06 +0000
Message-ID: <27209.c319189693@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-319189693
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, upon further inspection, we may want to either drop the default split to bin for all executables or also enable the split for other components otherwise we very easily get packages with separate bin with back-reference to things in main output and it's rejected by nix due to cycle. Either we should enable all parts as separate by default or none of them and let users pick and choose.

From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Reorganize ocaml packages
Date: Tue, 29 Aug 2017 08:11:53 +0000
Message-ID: <18765.c325588424@nixpkgs.nixlore.dev>
In-Reply-To: <18765@nixpkgs.nixlore.dev>
References: <18765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18765#issuecomment-325588424
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just discovered this change and understands now why `ocamlPackages_4_04` and `ocamlPackages_4_05` were missing from top-level attributes.
It's a bit unfortunate that this change happened at a time where there is still zero documentation on nixpkgs' OCaml infrastructure and that deprecated aliases (apparently) generate no warning (or if they do, I've missed them).
I'm also not sure it makes sense to keep `ocamlPackages_latest` in the deprecated aliases given that this one is a moving set of packages.
That's why, when `ocamlPackages_latest` moved from 4.04 to 4.05, I first thought that OCaml 4.04 was not accessible anymore, before looking at the commit log...

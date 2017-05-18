From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Thu, 18 May 2017 18:57:09 +0000
Message-ID: <25658.c302509768@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-302509768
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch This now includes core_extended which means that you have almost all the dependencies of patdiff (to the exception of pcre which is not a Jane Street package). The problem with core_extended was that a shebang needed patching. I had no idea that even `/usr/bin/env` becomes unavailable during the build of a derivation.

@maurer It now seems that `ocamlPackages.janeStreet` is a super-set of the previously available Jane Street packages. So should we remove the previously available versions (for OCaml 4.03)?

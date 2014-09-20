From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 18:00:03 +0000
Message-ID: <4133.c56275281@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56275281
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vbgl Can you revert lablgtk to using only the lastest version and try my code above?

Done.

However, I’m not convinced by this pattern. It seems to me like we
forbid a function (mkOcamlPackages) to depend on the value of its
argument (ocaml) and instead ask the caller to correct the result
afterwards.

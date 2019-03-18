From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: generate and install zsh completion
Date: Mon, 18 Mar 2019 22:10:23 +0000
Message-ID: <57842.c474121016@nixpkgs.nixlore.dev>
In-Reply-To: <57842@nixpkgs.nixlore.dev>
References: <57842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57842#issuecomment-474121016
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kalbasit Any reason why the outputs for `buildGoModule` are firstly `out` wherein `buildGoPackage` it was `bin`?

The initial version of buildGoModule had both the $bin and the $out outputs. However, @Mic92 pointed out that all of the buildGoPackage derivations had a useful output ($bin) and a rather empty and useless output $out and he was unable to consolidate both due to all packages (and possibly outside nixpkgs) usage of buildGoPackage. Since buildGoModule was a new infrastructure, we wanted to consolidate the outputs.

> Hmm, I wasn't aware of `buildGoModule` (so many happenings in nixpkgs) but I'm presently surprised

https://kalbas.it/2019/03/17/announcing-the-new-golang-infrastructure-buildgomodule/ :)

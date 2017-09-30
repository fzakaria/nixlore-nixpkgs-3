From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] giac, xcas: init at 1.4.9
Date: Sat, 30 Sep 2017 22:18:46 +0000
Message-ID: <29947.c333339641@nixpkgs.nixlore.dev>
In-Reply-To: <29947@nixpkgs.nixlore.dev>
References: <29947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29947#issuecomment-333339641
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `fptrace -d deps.json nix-build '<nixpkgs>' -A giac-with-xcas` and then `<deps.json jq . | grep hevea | sort -u`. (NB. Apparently fptrace only works when nix sandboxing is disabled.)
This also let me know that `yacc` was unused (after all, `bison` is its replacement), `perl` did not run during the build (and so was not needed in `nativeBuildInputs`), and `gfortran` was only used as a library.

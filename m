From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashdb: 4.4-0.94 -> 4.4-1.0.0
Date: Sun, 04 Nov 2018 18:43:10 +0000
Message-ID: <49754.c435694851@nixpkgs.nixlore.dev>
In-Reply-To: <49754@nixpkgs.nixlore.dev>
References: <49754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49754#issuecomment-435694851
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 nope; ran in a pure shell, and works just fine for me. Here's how I tested; please let me know if I'm doing something wrong here:

    $ nix-build <NIXPKGS PATH> -A bashdb
    $ nix-shell -E "with import <nixpkgs> {}; callPackage $PWD/default.nix {}"
    $ cd result/bin
    $ ./bashdb -c ls

I can't figure out why you end up requiring pygments whereas I'm not.. I do see that there's a -S option (which is not working for me) that will pull in the python parts for highlighting support, so perhaps I should go ahead and add it as a `propagatedBuildInputs` anyways..

From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: init at 7.200.1b
Date: Wed, 06 Jul 2016 18:44:48 +0000
Message-ID: <16158.c230866853@nixpkgs.nixlore.dev>
In-Reply-To: <16158@nixpkgs.nixlore.dev>
References: <16158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16158#issuecomment-230866853
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: I think you are the expert on openblas here in nixpkgs. Could you give some insights in what would be the correct choice to fix the armadillo build?
`openblasCompat` seems to work, but as `armadillo` also supports specifying the integer width of the BLAS implementation this might be the better choice.
Which one do you think is the correct option: 

> BLAS and LAPACK libraries use "long" instead of "int"

or

> BLAS and LAPACK libraries use "long long" instead of "int"

Both seemed to work for me. (Which I find rather confusing actually.)

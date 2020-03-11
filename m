From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_suitesparse:_5.4.0_=E2=86=92_5.7.1_+_clean_up?=
Date: Wed, 11 Mar 2020 02:52:31 +0000
Message-ID: <82274.c597417698@nixpkgs.nixlore.dev>
In-Reply-To: <82274@nixpkgs.nixlore.dev>
References: <82274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82274#issuecomment-597417698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have spent a couple hours and purged it completely (see the commit message).

It builds both with and without cuda.

Now only checking the `makeFlags` if they are still needed remains but I have spent too much time on this already.

In the future we might clean the expression even further:

* I have opened an upstream issue to allow us to remove the Makefile editing: https://github.com/DrTimothyAldenDavis/SuiteSparse/issues/25
* Darwin dylib names might be fixed on master: https://github.com/DrTimothyAldenDavis/SuiteSparse/commit/f6daae26ee391e475e2295e77c839aa7c1a8b784
* Possibly split the package so that GEGL into individual packages for each dependency.
* SuiteSparse ships some Metis patches (the only critical is the Matlab signal-handling, not sure if anyone uses this with Matlab), we could try to get them upstream now that the upstream moved to GitHub and is active again: https://github.com/KarypisLab/METIS

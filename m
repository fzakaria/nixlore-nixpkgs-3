From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025-2 -> 2026
Date: Mon, 07 Dec 2026 02:45:33 +0000
Message-ID: <596822.c7470129181@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822#issuecomment-7470129181
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207024533.egc9f9_F_BA4ia9_gKr-yvgccRGMh9eHca6w2IkE4cg@z>

> `aarch64-linux` doesn't build with the vampire bit reverted
> 
> ```
> isabelle-aarch64-linux> HOL: command "ML_file" running for 661.452s (line 25 of theory "HOL.Argo")
> isabelle-aarch64-linux> HOL FAILED (see also "isabelle build_log -H Error HOL")
> isabelle-aarch64-linux> *** Failed to apply initial proof method (line 1244 of "~~/src/HOL/Binomial.thy"):
> isabelle-aarch64-linux> *** goal (1 subgoal):
> isabelle-aarch64-linux> ***  1. {T. T ⊆ insert a S ∧ P T}
> isabelle-aarch64-linux> ***     ⊆ {T. T ⊆ S ∧ P T} ∪
> isabelle-aarch64-linux> ***       {insert a T |T.
> isabelle-aarch64-linux> ***        T ⊆ S ∧
> isabelle-aarch64-linux> ***        P (insert a
> isabelle-aarch64-linux> ***            T)}
> isabelle-aarch64-linux> *** At command "by" (line 1244 of "~~/src/HOL/Binomial.thy")
> isabelle-aarch64-linux> Unfinished session(s): HOL
> isabelle-aarch64-linux>
> ```
> 
> Changing 'back' to this change gets it to build.
> 
> x86_64-linux doesn't seem to build and stalls at
> 
> ```
> isabelle-x86_64-linux> Pure: theory ML_Bootstrap 100% (0.058s cumulated time)
> isabelle-x86_64-linux> Pure: theory Pure.Sessions 100% (0.023s cumulated time)
> isabelle-x86_64-linux> *** Failure of consumer thread "Isabelle.Session.manager":
> isabelle-x86_64-linux> *** I/O error: Function not implemented
> ```

What system are you running this on? I've collected everything together in https://github.com/sempiternal-aurora/nixpkgs/tree/isabelle-2026 and it builds fine on both `x86_64-linux` and `aarch64-linux`.

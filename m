From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Sun, 24 Jan 2021 01:33:54 +0000
Message-ID: <65619.c766272595@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#issuecomment-766272595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with:
```
Compiling: /build/source/core/Aiger2Spec.o
In file included from ../core/Aiger2Spec.h:25,
                 from /build/source/core/Aiger2Spec.cc:42:
../core/SolverTypes.h:50:16: error: friend declaration of 'Minisat::Lit mkLit(Minisat::Var, bool)' specifies default arguments and isn't a definition [-fpermissive]
   50 |     friend Lit mkLit(Var var, bool sign = false);
      |                ^~~~~
../core/SolverTypes.h:58:14: error: friend declaration of 'Minisat::Lit Minisat::mkLit(Minisat::Var, bool)' specifies default arguments and isn't the only declaration [-fpermissive]
   58 | inline  Lit  mkLit     (Var var, bool sign) { Lit p; p.x = var + var + (int)sign; return p; }
      |              ^~~~~
../core/SolverTypes.h:50:16: note: previous declaration of 'Minisat::Lit Minisat::mkLit(Minisat::Var, bool)'
   50 |     friend Lit mkLit(Var var, bool sign = false);
      |                ^~~~~
/build/source/core/Aiger2Spec.cc: In function 'void aiger_LoadSpec(const char*, int, int, int, int, int, int, int&, Clauses&, Clauses&, Clauses&, Clauses&)':
/build/source/core/Aiger2Spec.cc:605:5: warning: this 'else' clause does not guard... [-Wmisleading-indentation]
  605 |     else ; // undefined = no constraint
      |     ^~~~
/build/source/core/Aiger2Spec.cc:608:4: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'else'
  608 |    if (refs[lit])
      |    ^~
In file included from ../core/Aiger2Spec.h:24,
                 from /build/source/core/Aiger2Spec.cc:42:
../mtl/Vec.h: In instantiation of 'void Minisat::vec<T>::capacity(int) [with T = Minisat::vec<Minisat::Lit>]':
../mtl/Vec.h:128:13:   required from 'void Minisat::vec<T>::growTo(int) [with T = Minisat::vec<Minisat::Lit>]'
../mtl/Vec.h:86:48:   required from 'void Minisat::vec<T>::push(const T&) [with T = Minisat::vec<Minisat::Lit>]'
/build/source/core/Aiger2Spec.cc:135:32:   required from here
../mtl/Vec.h:112:54: warning: 'void* realloc(void*, size_t)' moving an object of non-trivially copyable type 'class Minisat::vec<Minisat::Lit>'; use 'new' and 'delete' instead [-Wclass-memaccess]
  112 |     if (add > INT_MAX - cap || ((data = (T*)::realloc(data, (cap += add) * sizeof(T))) == NULL) && errno == ENOMEM)
      |                                             ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from ../core/Aiger2Spec.h:24,
                 from /build/source/core/Aiger2Spec.cc:42:
../mtl/Vec.h:44:7: note: 'class Minisat::vec<Minisat::Lit>' declared here
   44 | class vec {
      |       ^~~
make: *** [../mtl/template.mk:72: /build/source/core/Aiger2Spec.o] Error 1
```

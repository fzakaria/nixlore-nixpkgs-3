From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octomap: 1.10.1 -> 2.0.1
Date: Sat, 28 Nov 2026 14:21:00 +0000
Message-ID: <594333.c7240602470@nixpkgs.nixlore.dev>
In-Reply-To: <594333@nixpkgs.nixlore.dev>
References: <594333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594333#issuecomment-7240602470
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128142100.20G-0B-BI4UG56mbKoothuRmshHdziib6a7liriS0Xs@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594333`
Commit: `9a3a91e069482d9183ad4dadf7267aa53cdc081d`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- dartsim
- python313Packages.dartsim
- python314Packages.dartsim

  ✅ 27 packages built:

- octomap
- fcl
- coal
- pinocchio
- python313Packages.coal
- python313Packages.pinocchio
- python313Packages.example-robot-data
- ndcurves
- python313Packages.ndcurves
- python314Packages.coal
- python314Packages.example-robot-data
- python314Packages.pinocchio
- crocoddyl
- aligator
- rtabmap
- toppra
- tsid
- python313Packages.tsid
- mim-solvers
- python314Packages.ndcurves
- python314Packages.tsid
- python313Packages.crocoddyl
- python313Packages.aligator
- python313Packages.mim-solvers
- python314Packages.crocoddyl
- python314Packages.aligator
- python314Packages.mim-solvers

---

Error logs: `x86_64-linux`

dartsim
<pre>[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/SemiImplicitEulerIntegrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/Lemke.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/ODELCPSolver.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GenericMultiObjectiveProblem.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GradientDescentSolver.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveProblem.cpp.o
/build/source/dart/optimizer/Function.cpp: In lambda function:
/build/source/dart/optimizer/Function.cpp:132:19: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  132 |   mCostFunction = [=](const Eigen::VectorXd&amp;) {
      |                   ^
/build/source/dart/optimizer/Function.cpp:132:19: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
cc1plus: all warnings being treated as errors
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:544: dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3555: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4398: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:949: tests] Error 2</pre>

python313Packages.dartsim
<pre>[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/SemiImplicitEulerIntegrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/Lemke.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/ODELCPSolver.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GenericMultiObjectiveProblem.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GradientDescentSolver.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveProblem.cpp.o
/build/source/dart/optimizer/Function.cpp: In lambda function:
/build/source/dart/optimizer/Function.cpp:132:19: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  132 |   mCostFunction = [=](const Eigen::VectorXd&amp;) {
      |                   ^
/build/source/dart/optimizer/Function.cpp:132:19: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveSolver.cpp.o
cc1plus: all warnings being treated as errors
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:544: dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3678: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4521: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:949: tests] Error 2</pre>

python314Packages.dartsim
<pre>[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/SemiImplicitEulerIntegrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/Lemke.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/ODELCPSolver.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GenericMultiObjectiveProblem.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GradientDescentSolver.cpp.o
/build/source/dart/optimizer/Function.cpp: In lambda function:
/build/source/dart/optimizer/Function.cpp:132:19: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  132 |   mCostFunction = [=](const Eigen::VectorXd&amp;) {
      |                   ^
/build/source/dart/optimizer/Function.cpp:132:19: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveProblem.cpp.o
cc1plus: all warnings being treated as errors
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:544: dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3678: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4521: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:949: tests] Error 2</pre>

dartsim fixed in https://github.com/NixOS/nixpkgs/pull/582140

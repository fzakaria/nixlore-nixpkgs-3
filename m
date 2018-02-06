From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq native_compute not working under NixOS
Date: Tue, 06 Feb 2018 13:22:19 +0000
Message-ID: <34657.c363420343@nixpkgs.nixlore.dev>
In-Reply-To: <34657@nixpkgs.nixlore.dev>
References: <34657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34657#issuecomment-363420343
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce your problem using the `default.nix` provided in the master branch of the Coq repository:
```
$(nix-build --arg pkgs "import <unstable> {}" --arg doCheck false --no-out-link)/bin/coqc test.v
```
gives:
```
File "/tmp/Coq_native4d641c.native", line 1:
Error: /nix/store/zm1nwr84j07wbldsshbfmc3ikrf6kp7n-coq/lib/coq/kernel/nativevalues.cmi
is not a compiled interface for this version of OCaml.
It seems to be for an older version of OCaml.
File "test.v", line 1, characters 0-29:
Warning: Native compiler exited with status 2
[native-compiler-failed,native-compiler]
File "test.v", line 1, characters 0-29:
Error: Anomaly "Compilation failure."
Please report at http://coq.inria.fr/bugs/.
```
EDIT: and in this case, moving `ocaml` and `findlib` from `buildInputs` to `propagatedBuildInputs` doesn't fix it.

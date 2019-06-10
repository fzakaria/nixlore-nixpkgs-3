From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Mon, 10 Jun 2019 22:21:07 +0000
Message-ID: <62933.c500616103@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500616103
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm currently stuck on is `libMesaOpenCL.so`, which as built contains a reference to `/nix/store/i9xsrfn3isrpzdw1xn2rxdfiwg3n230d-mesa-noglu-18.3.4/lib/gallium-pipe.so`, but this file has to be located in -drivers (or -opencl) to avoid circular references.  The common solution that I find in other packages is to perform a text substitution in the corresponding `.la` file, but `libMesaOpenCL.so` is not linked like a normal library, but instead `dlopen()`ed by the ICD loader (the actual `libOpenCL.so`, the `ocl-icd` package in Nix).

I'll see if Mesa has some compilation options I can tweak, but how is this kind of stuff otherwise handled normally?

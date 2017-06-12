From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generic-builder: Use buildInputs for haskell deps
Date: Mon, 12 Jun 2017 21:19:01 +0000
Message-ID: <26480.c307932358@nixpkgs.nixlore.dev>
In-Reply-To: <26480@nixpkgs.nixlore.dev>
References: <26480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26480#issuecomment-307932358
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK. The problem was stdenv was still using the `propagated-native-build-inputs` file, for non-cross. Rather than go back to using that file, I skipped the redundant traversal and just used the `nativePks` variable which stdenv defined the first time.

Unfortunately, when I actually merge support for cross, I'll need to conditionally swap out `nativePkgs` for `crossPkgs`. There's no way to write a non-conditional expression now due to the poor design of stdenv's `setup.sh` with these matters, but I plan on fixing these in the future with by introducing `${build,host,target}Pkgs`, which will unconditionally collect the corresponding inputs. For a sneak preview, see https://github.com/obsidiansystems/nixpkgs/commit/stdenv-setup-ng

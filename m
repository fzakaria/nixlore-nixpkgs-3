From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Fri, 29 Jun 2018 08:57:30 +0000
Message-ID: <40689.c401293724@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-401293724
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

** Edit **
I expected that it was a tensorflow-specific thing since I didn't see any reaction on `--action_env` (and didn't expect bazel designers to implement such a non-intuitive behavior). Probably I was wrong. By "cc actions" do you mean executing GCC? If so, than it may be exactly my case.

I was able to overcome the `_FORTIFY_SOURCE redefined -Werror` problem with the following hand-made GCC wrapper
```
    gccnh = stdenv.mkDerivation {
      name = "gccnh";
      buildCommand = ''
        . $stdenv/setup
        mkdir -p $out/bin

        for prog in as  c++  cc  cpp  g++  ld  ld.bfd  ld.gold ; do
          ln -s ${stdenv.cc}/bin/$prog $out/bin/$prog
        done

        cat >$out/bin/gcc <<"EOF"
        #!/bin/sh
        export hardeningDisable=all
        exec "${stdenv.cc}/bin/gcc" "''${extraFlagsArray[@]}" "$@"
        EOF
        chmod +x $out/bin/gcc
        '';
    };
```
I used this wrapper manually, inside nix-shell, as following:
```
$ CC="$gccnh/bin/gcc" bazel build $bazelTarget
```
Not sure if hardening was the only problem or not (bazel still works)

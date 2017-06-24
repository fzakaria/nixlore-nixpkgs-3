From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sat, 24 Jun 2017 19:14:15 +0000
Message-ID: <24844.c310860204@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-310860204
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... right, I was just using some random existing .so file and that had
the SONAME set, so it was linked by that rather than path. Whoops.

Thanks for clarifying!

On Sat, 2017-06-24 at 10:36 -0700, Will Dietz wrote:
> @ben0x539 seems to for me? Here's a quick test:
>
> ```
> with import <nixpkgs> {};
> 
> rec {
>   foo = stdenv.mkDerivation {
>     name = "libfoo";
> 
>     buildCommand = ''
>       echo "int foo() { return 5; }" >> foo.c
> 
>       cc foo.c -o libfoo.so -shared
> 
>       mkdir -p $out/lib
>       mv libfoo.so $out/lib
>     '';
>   };
> 
>   main = stdenv.mkDerivation {
>     name = "abspath-test";
> 
>     buildInputs = [ foo ];
> 
>     buildCommand = ''
>       cat >>main.c <<EOF
>       #include <stdio.h>
>       int foo();
>       int main() {
>         printf("foo: %d\n", foo());
>         return 0;
>       }
>       EOF
> 
>       cc main.c -o main -lfoo
> 
>       mkdir -p $out/bin
>       mv main $out/bin/
>     '';
>   };
> 
>   main-abs = stdenv.mkDerivation {
>     name = "abspath-test";
> 
>     buildInputs = [ foo ];
> 
>     buildCommand = ''
>       cat >>main.c <<EOF
>       #include <stdio.h>
>       int foo();
>       int main() {
>         printf("foo: %d\n", foo());
>         return 0;
>       }
>       EOF
> 
>       cc main.c -o main ${foo}/lib/libfoo.so
> 
>       mkdir -p $out/bin
>       mv main $out/bin/
>     '';
>   };
> 
> }
> ```
>
>

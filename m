From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: password-store-1.7.3 fails to build on darwin
Date: Mon, 18 Nov 2019 22:37:10 +0000
Message-ID: <58975.c555243085@nixpkgs.nixlore.dev>
In-Reply-To: <58975@nixpkgs.nixlore.dev>
References: <58975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58975#issuecomment-555243085
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a suspiciously similar issue:

I'm trying to install pass-otp using nix `pass.withExtensions (es: [ es.pass-otp ])`, this works on two linux boxes and one
mac but not the other. Seemingly because of test failures but I'm not sure why
the tests are failing.

Further digging has revealed that the failing test is one of the tests for
regular pass and that pass installs fine if I drop the pass-otp extension. I
still don't have any idea why it works fine with the extension on another mac.
```
ok 1 - Make sure we can run pass
ok 2 - Make sure we can initialize our test store
# passed all 2 test(s)
1..2
not ok 1 - Test "generate" command
#       
#               "$PASS" init $KEY1 &&
#               "$PASS" generate cred 19 &&
#               [[ $("$PASS" show cred | wc -m) -eq 20 ]]
#       
not ok 2 - Test replacement of first line
#       
#               "$PASS" insert -m cred2 <<<"$(printf "this is a big\\npassword\\nwith\\nmany\\nlines\\nin it bla bla")" &&
#               "$PASS" generate -i cred2 23 &&
#               [[ $("$PASS" show cred2) == "$(printf "%s\\npassword\\nwith\\nmany\\nlines\\nin it bla bla" "$("$PASS" show cred2 | head -n 1)")" ]]
#       
# failed 2 among 2 test(s)
1..2
make: *** [Makefile:72: tests/t0010-generate-tests.sh] Error 1
builder for '/nix/store/3h3w38pganm4jzws1wv0lp91wn01q7r1-password-store-1.7.3.drv' failed with exit code 2
```
I suspect there's an impurity in the tests or something because some people can reproduce this but others can't.

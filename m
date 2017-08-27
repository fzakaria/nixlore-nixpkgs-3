From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 03:15:28 +0000
Message-ID: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`findInputs` no longer returns the propagated inputs of a derivation

### Steps to reproduce
* please execute the below nix expression
``` nix
with import <nixpkgs> {};
let
  deriv = name: props: stdenv.mkDerivation {
    name = name;
    phases = [ "installPhase" ];
    propagatedBuildInputs = [ props ];
    installPhase = ''
      mkdir -p $out/nix-support
      for i in $propagatedBuildInputs; do
        echo PROP-IN-FOR-$name
        echo $i
        echo $i >> $out/nix-support/propagated-build-inputs
      done
    '';
  };
  A = deriv "A" B;
  B = deriv "B" C;
  C = deriv "C" nix;
  A1 = deriv "A1" B1;
  B1 = deriv "B1" C1;
  C1 = deriv "C1" nix;
  derivs = [ A A1 ];
in
  stdenv.mkDerivation {
    name = "test";
    phases = [ "installPhase" ];
    propagatedBuildInputs = derivs;
    installPhase = ''
      mkdir $out
      propagated=""
      for i in $propagatedBuildInputs; do
        echo PROP-OUT-FOR-$name
        echo $i
        local p
        findInputs $i p propagated-build-inputs
        propagated="$propagated $p"
      done
      echo PROPAGATED
      echo $propagated
    '';
  }

```
### Expected behaviour
`echo $propagated` (the last line of the above code) lists all the progagated inputs

### Actual behaviour
* The second last line of the output contains two derivations pointing to `A`
```
$ nix-build test.nix --show-trace
these derivations will be built:
  /nix/store/18d3zfgxgwnmzggk9dsb7vgb2hvwg9di-C1.drv
  /nix/store/x8ygbxngihwyr3xl0jc71yvba3d23y8c-C.drv
  /nix/store/2pc9fs958psarpnfksrzi7vnjd0m90pl-B.drv
  /nix/store/3dhdw7y5qf7j71piw48insdh15x7c77i-B1.drv
  /nix/store/f94bzzh54d0dg5zlpyi9q0j3gfw3c7l0-A1.drv
  /nix/store/icwqmrjf95hv9g8xfsrijp05qr8906ls-A.drv
  /nix/store/vvzbrccjmh43vxnj6b5fsm4nip4fwghj-test.drv
building path(s) ‘/nix/store/rf6fvwhbqjkdr9ki7x1yl89qvj06ixyz-C’
building path(s) ‘/nix/store/p19i3r07lap9hqz386givgzpbb1da6j2-C1’
installing
PROP-IN-FOR-C
/nix/store/mkmm32n05qg9nhssdb4ldpam17fj0yky-nix-1.11.13-dev
installing
building path(s) ‘/nix/store/1dh3h878fny24czzpwf7nbsv0chnn7q2-B’
PROP-IN-FOR-C1
/nix/store/mkmm32n05qg9nhssdb4ldpam17fj0yky-nix-1.11.13-dev
building path(s) ‘/nix/store/clyi5jd9j8v3kgysjh5cx009945k8jma-B1’
installing
PROP-IN-FOR-B
/nix/store/rf6fvwhbqjkdr9ki7x1yl89qvj06ixyz-C
building path(s) ‘/nix/store/f52xkncbdvfc03qg3y88ydlvp5426ks5-A’
installing
PROP-IN-FOR-B1
/nix/store/p19i3r07lap9hqz386givgzpbb1da6j2-C1
building path(s) ‘/nix/store/mx0cf07xwjhmmqv1iw4qdy9g6dlz8qn9-A1’
installing
PROP-IN-FOR-A
/nix/store/1dh3h878fny24czzpwf7nbsv0chnn7q2-B
installing
PROP-IN-FOR-A1
/nix/store/clyi5jd9j8v3kgysjh5cx009945k8jma-B1
building path(s) ‘/nix/store/3si4ciki7j1yaklvrwmqfibrwhflb5pv-test’
installing
PROP-OUT-FOR-test
/nix/store/f52xkncbdvfc03qg3y88ydlvp5426ks5-A
PROP-OUT-FOR-test
/nix/store/mx0cf07xwjhmmqv1iw4qdy9g6dlz8qn9-A1
PROPAGATED
/nix/store/f52xkncbdvfc03qg3y88ydlvp5426ks5-A /nix/store/f52xkncbdvfc03qg3y88ydlvp5426ks5-A
/nix/store/3si4ciki7j1yaklvrwmqfibrwhflb5pv-test
```
## Technical details

* System: (NixOS: 17.09pre113138.96457d26dd (Hummingbird))
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09pre113138.96457d26dd
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28600

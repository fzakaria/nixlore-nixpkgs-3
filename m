From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt510 binaries broken on 18.03 on non-NixOS
Date: Tue, 15 May 2018 23:33:29 +0000
Message-ID: <38832.c389347215@nixpkgs.nixlore.dev>
In-Reply-To: <38832@nixpkgs.nixlore.dev>
References: <38832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38832#issuecomment-389347215
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up:

On my system as well, the problem appears specific to 5.10-- using 5.9 seems to work?

```
$ nix build '(let pkgs = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/e0d6edddd7f3df2cecbe24c527f8dc5286564235.tar.gz) {}; in with pkgs; runCommand "sandbox-test" { buildInputs = [ qt510.qtbase ];  } "(LD_DEBUG=all uic --help || :;) |& tee $out")' -o qt510-ld_debug
$ nix build '(let pkgs = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/e0d6edddd7f3df2cecbe24c527f8dc5286564235.tar.gz) {}; in with pkgs; runCommand "sandbox-test" { buildInputs = [ qt59.qtbase ];  } "(LD_DEBUG=all uic --help || :;) |& tee $out")' -o qt59-ld_debug
```

The former fails to find the qtcore library, the latter seems to work as expected.

I'm poking at strace/ltrace, nothing stands out just yet.  LMK if there's anything I can try to help sort this out!

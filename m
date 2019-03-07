From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: Make it build on macOS
Date: Thu, 07 Mar 2019 16:32:33 +0000
Message-ID: <56969.c470596756@nixpkgs.nixlore.dev>
In-Reply-To: <56969@nixpkgs.nixlore.dev>
References: <56969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56969#issuecomment-470596756
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that build machine is having problems with resource limits, make files when going into recursive targets:
```
make  all-recursive
make[4]: Entering directory '/private/tmp/nix-build-strongswan-5.7.1.drv-0/strongswan-5.7.1/src/libstrongswan'
/nix/store/g9cis4hsnzcjkzfa77nif7kzq9bsqmpg-bash-4.4-p23/bin/bash: fork: retry: Resource temporarily unavailable
/nix/store/g9cis4hsnzcjkzfa77nif7kzq9bsqmpg-bash-4.4-p23/bin/bash: fork: retry: Resource temporarily unavailable
/nix/store/g9cis4hsnzcjkzfa77nif7kzq9bsqmpg-bash-4.4-p23/bin/bash: fork: retry: Resource temporarily unavailable
/nix/store/g9cis4hsnzcjkzfa77nif7kzq9bsqmpg-bash-4.4-p23/bin/bash: fork: retry: Resource temporarily unavailable
/nix/store/g9cis4hsnzcjkzfa77nif7kzq9bsqmpg-bash-4.4-p23/bin/bash: fork: Resource temporarily unavailable
make[4]: *** [Makefile:2170: all-recursive] Error 254
make[4]: Leaving directory '/private/tmp/nix-build-strongswan-5.7.1.drv-0/strongswan-5.7.1/src/libstrongswan'
make[3]: *** [Makefile:1298: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-strongswan-5.7.1.drv-0/strongswan-5.7.1/src/libstrongswan'
make[2]: *** [Makefile:529: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-strongswan-5.7.1.drv-0/strongswan-5.7.1/src'
make[1]: *** [Makefile:585: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-strongswan-5.7.1.drv-0/strongswan-5.7.1'
make: *** [Makefile:496: all] Error 2
```

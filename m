From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libyaml-cpp: 0.5.3 -> 0.6.1
Date: Tue, 30 Jan 2018 17:10:31 +0000
Message-ID: <34426.c361664026@nixpkgs.nixlore.dev>
In-Reply-To: <34426@nixpkgs.nixlore.dev>
References: <34426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34426#issuecomment-361664026
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Writing my WIP notes here so I can open issues later on or work on those directly)

Ok, there seemse to be (not just locally) some weird build errors with `powerdns`, `openxcom` and `ring-daemon`.

- `ring-daemon` seems to fail since a while. That is most likely due to `pjsip` being a newer version now. The last successful build was somewhere last year: https://hydra.nixos.org/build/57378758

- `powerdns` fails with the following log, reverting 133ff57 fixes it...
  ```
  /nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash ../../libtool  --tag=CXX   --mode=link g++  -fPIE -DPIE -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 --param ssp-buffer-size=4 -fstack-protector -Wall -g -O2 -module -avoid-version -Wl,-z -Wl,relro -Wl,-z -Wl,now  -o libgeoipbackend.la -rpath /nix/store/45xa0g9x67x4rg4j25d48ipcwrh2ssdz-powerdns-4.0.5/lib/pdns geoipbackend.lo -Llib -lyaml-cpp -L/nix/store/f600fiy35cvzdaq91x6hhazpkh6w679d-geoip-1.6.12/lib -lGeoIP 
  ../../libtool: line 6000: cd: lib: No such file or directory
  libtool: link: cannot determine absolute directory name of `lib'
  ```
- `openxcom` fails since `ceil` is now suddenly undeclared despite `<cmath>` being imported. Failing lines are https://github.com/SupSuper/OpenXcom/blob/master/src/Basescape/CraftInfoState.cpp#L168

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcsh: test suite failure
Date: Wed, 05 Jul 2017 18:53:12 +0000
Message-ID: <27134.c313193797@nixpkgs.nixlore.dev>
In-Reply-To: <27134@nixpkgs.nixlore.dev>
References: <27134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27134#issuecomment-313193797
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this issue. `vcsh` compiles just fine for me:

~~~
❯ git log -1
commit 2521af87ad0ce3fbf4a22891a68a507a1c197844
Author: Vincent Laporte <Vincent.Laporte@gmail.com>
Date:   Wed Jul 5 18:05:09 2017 +0000

    obuild: remove dependency on findlib
❯ nix-build . -A vcsh
these paths will be fetched (5.65 MiB download, 20.96 MiB unpacked):
  /nix/store/lhlia8440dcsvpvnbql69agc86m0amxb-bash-4.4-p12
  /nix/store/p8cygbz0wk7fmfdbpvf114hp9vkgszh0-vcsh-1.20170226
  /nix/store/vzhrb2vwp5z5ijzaigrah9pifp3nn41p-glibc-2.25
fetching path ‘/nix/store/vzhrb2vwp5z5ijzaigrah9pifp3nn41p-glibc-2.25’...

*** Downloading ‘https://cache.nixos.org/nar/13bndlm08iyjlk8h204rxrx7v14xmnigbv7yj5qsn6lc96ricy71.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/vzhrb2vwp5z5ijzaigrah9pifp3nn41p-glibc-2.25’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5419k  100 5419k    0     0  2642k      0  0:00:02  0:00:02 --:--:-- 2642k

fetching path ‘/nix/store/lhlia8440dcsvpvnbql69agc86m0amxb-bash-4.4-p12’...

*** Downloading ‘https://cache.nixos.org/nar/0rl2v03rih14qzxmy58p36ywkpizhgc21xdr8vrsl3n8s60j98kk.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/lhlia8440dcsvpvnbql69agc86m0amxb-bash-4.4-p12’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  354k  100  354k    0     0  1487k      0 --:--:-- --:--:-- --:--:-- 1494k

fetching path ‘/nix/store/p8cygbz0wk7fmfdbpvf114hp9vkgszh0-vcsh-1.20170226’...

*** Downloading ‘https://cache.nixos.org/nar/14xhb0x2cqr8szdh8xf58pp6vf6bhj5v7l53bfhzvbklwvflwm9q.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/p8cygbz0wk7fmfdbpvf114hp9vkgszh0-vcsh-1.20170226’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 13140  100 13140    0     0  18562      0 --:--:-- --:--:-- --:--:-- 18585

~~~

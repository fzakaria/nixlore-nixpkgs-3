From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-collect-garbage:_error:_invalid_generation_specifier_?= =?utf-8?q?=E2=80=98=E2=80=99?=
Date: Thu, 21 May 2015 21:45:35 +0000
Message-ID: <7933.c104430463@nixpkgs.nixlore.dev>
In-Reply-To: <7933@nixpkgs.nixlore.dev>
References: <7933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7933#issuecomment-104430463
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fixed in nix master but not yet in nixpkgs nixUnstable.

On Thu, May 21, 2015, 14:03 petarb notifications@github.com wrote:

> Not sure what happened here:
> 
> $ PAGER= nix-env --list-generations
>  123   2015-04-30 14:41:27
>  124   2015-05-06 17:13:07
>  125   2015-05-06 17:21:02   (current)
> 
> $ nix-collect-garbage -d
> removing old generations of profile /nix/var/nix/profiles/per-user/petar/channels
> error: invalid generation specifier ‘’
> Try ‘/nix/store/p5vbyx5flyyb2gjvfi2vkk7xp296kz3a-nix-1.9pre4100_4bbcfaf/bin/nix-env --help’ for more information.
> removing old generations of profile /nix/var/nix/profiles/default
> error: invalid generation specifier ‘’
> Try ‘/nix/store/p5vbyx5flyyb2gjvfi2vkk7xp296kz3a-nix-1.9pre4100_4bbcfaf/bin/nix-env --help’ for more information.
> finding garbage collector roots...
> deleting garbage...
> deleting ‘/nix/store/trash’
> deleting unused links...
> note: currently hard linking saves -0.00 MiB
> 0 store paths deleted, 0.00 MiB freed
> 
> $ ls -la /nix/var/nix/profiles/per-user/petar
> total 20
> drwxr-xr-x 2 petar petar 4096 May 21 22:59 ./
> drwxr-xr-x 3 petar petar 4096 Mar 20  2014 ../
> lrwxrwxrwx 1 petar petar   17 May 21 22:45 channels -> channels-187-link/
> lrwxrwxrwx 1 petar petar   60 Apr  8 14:41 channels-185-link -> /nix/store/caz6qnfv771hi7b86fqrlihwxnpdljq0-user-environment/
> lrwxrwxrwx 1 petar petar   60 May  6 17:02 channels-186-link -> /nix/store/gbsjsvj3zk4bnhys040pfdfcdcap1jdb-user-environment/
> lrwxrwxrwx 1 petar petar   60 May 21 22:45 channels-187-link -> /nix/store/i93zdrzm93rif9vxf6kwdynr4kdnz745-user-environment/
> 
> $ ls -la /nix/var/nix/profiles
> total 24
> drwxr-xr-x 3 petar petar 4096 May 21 22:59 ./
> drwxr-xr-x 9 petar petar 4096 Mar 16  2014 ../
> lrwxrwxrwx 1 petar petar   16 May  6 17:21 default -> default-125-link/
> lrwxrwxrwx 1 petar petar   60 Apr 30 14:41 default-123-link -> /nix/store/q3i6wskd7pqxp97qvi506gqablbhqf8c-user-environment/
> lrwxrwxrwx 1 petar petar   60 May  6 17:13 default-124-link -> /nix/store/ad8ac5yx1227cf1in45llf21kl3dr6c9-user-environment/
> lrwxrwxrwx 1 petar petar   60 May  6 17:21 default-125-link -> /nix/store/hpqcxr82wrcfifz1nqbj8yr17jxzngl5-user-environment/
> drwxr-xr-x 3 petar petar 4096 Mar 20  2014 per-user/
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7933.

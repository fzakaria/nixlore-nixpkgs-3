From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't work for setting separateDebugInfo
Date: Sun, 08 Nov 2015 17:04:18 +0000
Message-ID: <10721.c154841265@nixpkgs.nixlore.dev>
In-Reply-To: <10721@nixpkgs.nixlore.dev>
References: <10721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10721#issuecomment-154841265
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
With change (b4167e51a93dc9a756f1bc54dac9e72fee2d375f):

```
$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:27.43 0:27.52 0:27.54
        Maximum resident set size (kbytes): 1749328 1749800 1750280

$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode --eval -E "import ~/nixpkgs {}" -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.10
        Maximum resident set size (kbytes): 16540 16560 16568

$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs -A firefox -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.47 0:00.47 0:00.48
        Maximum resident set size (kbytes): 67324 67496 67556

$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs/nixos -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:13.99 0:14.02 0:14.08
        Maximum resident set size (kbytes): 984820 984844 985180
```

Without change (1962484d15f401f44b220b47fdfd8f5ec179838e):

```
$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:24.90 0:24.92 0:25.12
        Maximum resident set size (kbytes): 1608744 1609020 1609164

$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode --eval -E "import ~/nixpkgs {}" -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.10
        Maximum resident set size (kbytes): 16552 16636 16656 16656 16712

$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs -A firefox -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.40 0:00.40 0:00.41
        Maximum resident set size (kbytes): 59916 59932 59948

$ `which time` -v bash -c '~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs/nixos -k --show-trace &> /dev/null'
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:12.50 0:12.52 0:12.59 0:12.75 0:12.76
        Maximum resident set size (kbytes): 864920 865424 866248 866480 866496
```

So it's about 12% overhead in memory & time.

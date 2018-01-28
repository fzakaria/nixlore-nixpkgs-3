From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Sun, 28 Jan 2018 03:11:29 +0000
Message-ID: <34312.r92041970@nixpkgs.nixlore.dev>
In-Reply-To: <34312@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#pullrequestreview-92041970
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Minor fixups on cpupower.

Also, seems to have reference to build-time bash:
```
$ nix why-depends --all ./result/ /nix/store/0w5g7g0ddn0yqb1mjfnhdsnh0lg2mcn4-bash-4.4-p12
/nix/store/jkj7l0b0jn2z4mgavnh99qryamifxhis-cpupower-4.9.78-aarch64-unknown-linux-musl
╚═══bin/cpufreq-bench_plot.sh: …#!/nix/store/0w5g7g0ddn0yqb1mjfnhdsnh0lg2mcn4-bash-4.4-p12/bin/bash..# This p…
    share/doc/cpupower/cpufreq-bench_script.sh: …#!/nix/store/0w5g7g0ddn0yqb1mjfnhdsnh0lg2mcn4-bash-4.4-p12/bin/bash..# This p…
    => /nix/store/0w5g7g0ddn0yqb1mjfnhdsnh0lg2mcn4-bash-4.4-p12
```
Not a big deal (script doesn't seem critical but might be good to either patch it or remove it to keep the closure neat).

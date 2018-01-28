From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Sun, 28 Jan 2018 23:45:43 +0000
Message-ID: <34312.c361107694@nixpkgs.nixlore.dev>
In-Reply-To: <34312@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#issuecomment-361107694
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill The reference to bash is being added by patchShebangs:
```
patching script interpreter paths in /nix/store/09gkqc8bjh2cw9rbkf2jw47fnn30shv3-cpupower-4.9.78-aarch64-unknown-linux-gnu
/nix/store/09gkqc8bjh2cw9rbkf2jw47fnn30shv3-cpupower-4.9.78-aarch64-unknown-linux-gnu/bin/cpufreq-bench_plot.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/09gkqc8bjh2cw9rbkf2jw47fnn30shv3-cpupower-4.9.78-aarch64-unknown-linux-gnu/share/doc/cpupower/cpufreq-bench_script.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
```

It seems to me like patchShebangs doesn't do the right thing when cross compiling.

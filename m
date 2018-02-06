From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.1.2 to 5.10.2
Date: Tue, 06 Feb 2018 14:30:53 +0000
Message-ID: <34662.c363439064@nixpkgs.nixlore.dev>
In-Reply-To: <34662@nixpkgs.nixlore.dev>
References: <34662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34662#issuecomment-363439064
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While running nix-review on that PR i noticed that during compilation of `rocksdb` the following output appears:

```
building '/nix/store/9gbsa0bv2ssl1cg0akslgmg4v92ccswp-rocksdb-5.10.2.drv'...
building '/nix/store/ggmc5681qmypmd3gv0r9q3dbiygzsw0n-rocksdb-5.10.2.drv'...
building '/nix/store/kbn3drrjjamlvxj1wcy6ac6fnrmaqinm-rocksdb-5.10.2.drv'...
unpacking sources
unpacking source archive /nix/store/2d98qpdjk8kwk251hj5gwxsy1106gizn-source
source root is source
patching sources
configuring
no configure script, doing nothing
unpacking sources
building
unpacking source archive /nix/store/2d98qpdjk8kwk251hj5gwxsy1106gizn-source
build flags: -j8 -l8 SHELL=/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash USE_RTTI=1 DEBUG_LEVEL=0 shared_lib static_lib
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
source root is source
unpacking sources
unpacking source archive /nix/store/2d98qpdjk8kwk251hj5gwxsy1106gizn-source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash USE_RTTI=1 DEBUG_LEVEL=0 shared_lib static_lib
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash USE_RTTI=1 DEBUG_LEVEL=0 shared_lib static_lib
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: perl: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: perl: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: perl: command not found
  GEN      util/build_version.cc
  GEN      util/build_version.cc
  GEN      util/build_version.cc
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: which: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: perl: command not found
/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash: perl: command not found
```

Perl and which are shown multiple times as missing. The build didn't finish yet. @adevress Do you know if we might want to add those to the `nativeBuildInputs`?

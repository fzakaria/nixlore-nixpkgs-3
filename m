From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error is blocking jobsets
Date: Wed, 01 Apr 2020 17:11:38 +0000
Message-ID: <83647.c607377059@nixpkgs.nixlore.dev>
In-Reply-To: <83647@nixpkgs.nixlore.dev>
References: <83647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83647#issuecomment-607377059
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nix:

```
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
401b5bc5418f3eb6d57da9d9e66df055f8bce122
75db069f927ffaf38ac6ef2d8143926b724ca935
d700eecea9a274c1b45549141f40180ac74454ce
22a754c091f765061f59bef5ce091268493bb138
887030f211dcd062a73021b1cc289992502b35e4
d37dc71e3cf077fa5d24a9bf8395deae21cc4410
We cannot bisect more!
```

 * NixOS/nix@401b5bc5418f3eb6d57da9d9e66df055f8bce122
 * NixOS/nix@75db069f927ffaf38ac6ef2d8143926b724ca935
 * ~~NixOS/nix@d700eecea9a274c1b45549141f40180ac74454ce~~ (only adds a test)
 * NixOS/nix@22a754c091f765061f59bef5ce091268493bb138
 * ~~NixOS/nix@887030f211dcd062a73021b1cc289992502b35e4~~ (unrelated emacs thing)
 * NixOS/nix@d37dc71e3cf077fa5d24a9bf8395deae21cc4410

All had to be skipped as the tests won't pass.

* * *

EDIT: It looks like NixOS/nix@75db069f927ffaf38ac6ef2d8143926b724ca935 may be the regression.

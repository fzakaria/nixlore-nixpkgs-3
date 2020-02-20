From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Thu, 20 Feb 2020 11:03:55 +0000
Message-ID: <79548.c588964175@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-588964175
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled over this issue before and had reported it to the samtools devs: https://github.com/samtools/samtools/issues/1183

I managed to compile pysam without the tests and thus to compile cnvkit:


```
self: super: {
  # pysam doesn't compile due to issues with `samtools import` during the test phase.
  # See https://github.com/samtools/samtools/issues/1183
  pysam = super.python38Packages.pysam.overrideAttrs (old: rec {
    preInstall = "";
    doInstallCheck = false;
  });
}
```
and using the overlay  ``cnvkit = python38Packages.cnvkit.override { pysam = pysam; };``

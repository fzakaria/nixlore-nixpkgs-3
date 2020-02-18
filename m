From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 18 Feb 2020 12:14:04 +0000
Message-ID: <80379.c587431707@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587431707
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a script to determine which packages cause the most transitive failures:

```
[('zjl4pbwar26kn4h1vffldazh3n1ns2fj-python3.7-pytest-timeout-1.3.3', 333),
 ('g4lj2f02pqj87vfmy2sypc7k7g8k14sv-python2.7-decorator-4.4.1', 154),
 ('8627r1m36krk4767l4vv5ljhf4j6n2xw-python3.8-fsspec-0.6.2', 22),
 ('7f18w1x5v2i17n4g2zzzg27br3k9sv11-ghostscript-9.50', 17),
 ('767sn47ai3q0vvwg1wm10pzmgy11hr64-kodi-18.5', 10),
 ('y5k2ff3y45cv0av9prylff4rzhm5mxn0-tensorflow-1.15.0', 9),
 ('h5588ngz0n72cmcwn5qjfixp12xx0drw-tensorflow-1.15.0', 8),
 ('0rz02m46032dzvqwhc9kmz381v4176cq-hscolour-1.24.4', 6),
 ('jcbmmjbp6ank5xkx9wdmrzcrjv681mlh-python3.7-pysam-0.15.3', 5),
 ('xvw3lmkp5lpba8rq0la92cc45pccm60m-torch-5.1', 5)]
```

Indeed, `pytest-timeout`, as @rnhmjoj already noticed, and also `decorator`. After that, it falls of quickly.

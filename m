From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Sun, 02 Oct 2016 23:10:38 +0000
Message-ID: <18660.c251002745@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-251002745
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a quick [benchmarking script](https://mexico.mit.edu/nixpkgs_bench.py). Here are some sample results; note that it varies between runs.

```
cowsay
                     before     after     delta     change
Elapsed time          0.109     0.094    -0.015  -13.7615%
Max RSS (Kbytes)    27663.6   27684.8     +21.2   +0.0766%

diffoscope
                     before     after     delta     change
Elapsed time           0.26      0.26      +0.0   +0.0000%
Max RSS (Kbytes)    51450.4   51534.0     +83.6   +0.1625%

firefox
                     before     after     delta     change
Elapsed time          0.288      0.27    -0.018   -6.2500%
Max RSS (Kbytes)    52466.8   52707.6    +240.8   +0.4590%

gnome3
                     before     after     delta     change
Elapsed time          0.596     0.595    -0.001   -0.1678%
Max RSS (Kbytes)    95241.6   95707.6    +466.0   +0.4893%
```

I don't think this patch will cause any significant performance problems.

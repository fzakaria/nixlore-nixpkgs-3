From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 10:49:56 +0000
Message-ID: <83234.r380166255@nixpkgs.nixlore.dev>
In-Reply-To: <83234@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#pullrequestreview-380166255
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kwohlfahrt I'm having trouble adding the downloaded Quartus files to my store:

```
$ nix-prefetch-url --type sha256 file:///home/doron/downloads/quartus/components/cyclone10lp-19.1.0.670.qdz
warning: dumping very large path (> 256 MiB); this may run out of memory
[265.7 MiB DL]
path is '/nix/store/03g98vrzc23nyicb105qj4ml2gvjv5hq-cyclone10lp-19.1.0.670.qdz'
1ccxq8n20y40y47zddkijcv41w3cddvydddr3m4844q31in3nxha
```

```
$ nix-prefetch-url --type sha256 file:///home/doron/downloads/quartus/QuartusLiteSetup-19.1.0.670-linux.run && nix-prefetch-url --type sha256 file:///home/doron/downloads/quartus/ModelSimSetup-19.1.0.670-linux.run
warning: dumping very large path (> 256 MiB); this may run out of memory
[2576.5 MiB DL]
path is '/nix/store/svq7aag9lc5mmbp0rr00qfqwk38hmf3k-QuartusLiteSetup-19.1.0.670-linux.run'
0wjsrcg3n3wn5i74xdjdcpxzjm92pril2r046ls2n8bjy9gxiy4s
warning: dumping very large path (> 256 MiB); this may run out of memory
[998.7 MiB DL]
path is '/nix/store/0bi68pph1sn7c1dgfg4d4dyvfglds1lv-ModelSimSetup-19.1.0.670-linux.run'
0j1vfr91jclv88nam2plx68arxmz4g50sqb840i60wqd5b0l3y6r
```

I also tried `nix-store --add-fixed sha256` for the same files and it didn't work either.

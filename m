From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dirac: init at 1.0.2
Date: Wed, 10 Feb 2016 19:30:26 +0000
Message-ID: <12922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12922
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally:

``` bash
[22:19] igor@igor-pc ~ $ nix-build ~/nixpkgs/ -A dirac
[22:21] igor@igor-pc ~ $ result/bin/dirac_encoder -CIF ~/homework/raw_video/bus.cif /tmp/bus.drc
[22:21] igor@igor-pc ~ $ result/bin/dirac_decoder /tmp/bus.drc /tmp/bus.cif
[22:23] igor@igor-pc ~ $ ~/homework/fmvc/build/tools/psnr $((352*288)) ~/homework/raw_video/bus.cif /tmp/bus.cif 
Frames = 225 PSNR = 33.4709 dB
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12922
base-commit: 99b43a25dd041e96302fc9a001cedb94a61f3bb6

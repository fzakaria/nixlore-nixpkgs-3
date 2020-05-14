From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testing{-python}.nix: Remove log pretty-printing cruft
Date: Thu, 14 May 2020 09:15:45 +0000
Message-ID: <87191.c628507755@nixpkgs.nixlore.dev>
In-Reply-To: <87191@nixpkgs.nixlore.dev>
References: <87191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87191#issuecomment-628507755
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, putting logs in an output makes the build non-reproducible. Let's pick a random line from a VM test run:
```
 machine# [    1.667557] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2 
```
The timestamp 1.667557 is unlikely to be the same across runs. So running with `--repeat N` will flag this build as non-reproducible.

More importantly, it's bad UX to have two different kinds of log. Also, viewing "pretty-printed" logs puts strain on Hydra since it needs to fetch paths from the binary cache and unpack them to serve them to the client (whereas regular logs are fetched from the binary cache by the client directly).

BTW, I believe I did mention during the Python migration that there was no need to port the logging stuff. We removed log pretty-printing everywhere else so why should we keep it here?

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests fail with random errors
Date: Tue, 30 May 2017 13:05:44 +0000
Message-ID: <23020.c304871941@nixpkgs.nixlore.dev>
In-Reply-To: <23020@nixpkgs.nixlore.dev>
References: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020#issuecomment-304871941
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, [one test on 17.03](http://hydra.nixos.org/build/53255942) started to fail reliably with
```
path ‘...-nixos-system-machine-17.03pre-git’ is not valid
```

The Hydra logs show that this started [precisely after](http://hydra.nixos.org/api/scmdiff?uri=https://github.com/NixOS/nixpkgs.git&type=git&branch=&rev2=a1788724051b2f21d202985c8295c6047fefd397&rev1=f0c4be2873d40b3c116ce64660d0a609c782b1d5) kernel updates, including 4.9.29 -> 4.9.30, but this seems to depend on the *host* kernel anyway &ndash; I can't reproduce the error locally (4.9.29 ATM).

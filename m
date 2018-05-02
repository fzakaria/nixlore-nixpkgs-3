From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headphone audio doesn't work anymore
Date: Wed, 02 May 2018 04:52:24 +0000
Message-ID: <34460.c385864488@nixpkgs.nixlore.dev>
In-Reply-To: <34460@nixpkgs.nixlore.dev>
References: <34460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34460#issuecomment-385864488
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my headphone audio broke between `18.03.git.e860b65 (Impala)` and `18.03.132217.c56ebaba1b0 (Impala)`.

I checked the volume levels (although they are getting set to zero on boot now, oddly). I also changed from the 4.14.38 kernel and tried 4.9:
`
  boot.kernelPackages = pkgs.linuxPackages_4_9;
`

but it still doesn't work:
working (18.03 pre): `Linux bsmith-desktop 4.9.80 #1-NixOS SMP Sat Feb 3 16:05:43 UTC 2018 x86_64 GNU/Linux` broken: `Linux bsmith-desktop 4.9.97 #1-NixOS SMP Sun Apr 29 09:32:03 UTC 2018 x86_64 GNU/Linux`

I checked lspci and all the devices still seem to show up too.

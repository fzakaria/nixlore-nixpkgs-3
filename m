From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pelican: Fix hash, disable broken tests
Date: Sun, 13 Mar 2016 11:31:21 +0000
Message-ID: <12983.c195939462@nixpkgs.nixlore.dev>
In-Reply-To: <12983@nixpkgs.nixlore.dev>
References: <12983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12983#issuecomment-195939462
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's weird. I tried to reproduce this on Darwin and on NixOS and I got different results. Running on NixOS, I can confirm that the hash is correct. Now I wonder why the hashes differ.

Here is what I got in a NixOS VM:

```
$ nix-prefetch-zip --hash-type sha256 https://github.com/getpelican/pelican/archive/3.6.3.tar.gz
hash is 1k572anw39rws67mvxl2w6y93y8w8q5smnwc0dd2gnnr16cc2vsh
path is /nix/store/vh1gf1rbzp39maij12k9247p3m7qsqjb-3.6.3.tar.gz
1k572anw39rws67mvxl2w6y93y8w8q5smnwc0dd2gnnr16cc2vsh
```

Running the same command on Darwin, I get this result:

```
$ nix-prefetch-zip --hash-type sha256 https://github.com/getpelican/pelican/archive/3.6.3.tar.gz
hash is 1sbnv8dvnlss3hx8bckq40mwk70y46ix422q7lhl8p3rqxsw7zma
path is /nix/store/qsivm49gjg919748d15iy6gf63nkyz45-3.6.3.tar.gz
1sbnv8dvnlss3hx8bckq40mwk70y46ix422q7lhl8p3rqxsw7zma
```

I will try to find out if that is maybe just happening on my specific box or a general thing and report back here later today.

From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `PYTHONHOME` propagates to subprocesses, breaking Python scripts written against different versions
Date: Wed, 08 Aug 2018 15:54:28 +0000
Message-ID: <44648.c411456870@nixpkgs.nixlore.dev>
In-Reply-To: <44648@nixpkgs.nixlore.dev>
References: <44648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44648#issuecomment-411456870
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I've managed to avoid my particular problems, since all of these scripts/derivations are under my control. I've replaced uses of `python3` (and `python`) with `python3.withPackages (p: [])`, so that everything gets its own `PYTHONHOME` variable rather than using a propagated value.

Still, this came as a bit of a "gotcha" to me. It doesn't seem to be documented either; the only stuff I could find were [IRC logs](https://logs.nix.samueldr.com/nixos/2017-10-27#662036) of a user "joko" who seemed to hit this same issue.

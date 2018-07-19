From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Thu, 19 Jul 2018 21:03:16 +0000
Message-ID: <31551.c406413554@nixpkgs.nixlore.dev>
In-Reply-To: <31551@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#issuecomment-406413554
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't think there is a way to do that. Nix doesn't really separate out licenses of "buildPackages" vs "hostPackages". Everything either evaluates or not. This ties into some of the cross stuff & what I think @nh2 is working on. At one point in time you could put ```unfreeRedistributable``` in the license and Hydra would evaluate it - but that appears to have been removed. If you had your own Hydra instance you could still do something like that with this in your config:
```
let lib = import <nixpkgs/lib>;

in {
  allowUnfree = false;
  whitelistedLicenses = [ lib.licenses.unfreeRedistributable ];
}
```
Or make up some other license for it.

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Sat, 16 Jan 2016 18:13:04 +0000
Message-ID: <12410.c172240316@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172240316
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have benchmarked the one-big-file approach vs. the many-little-files approach. There is not a significant difference in evaluation time between approaches. Therefore, I think the drawbacks of the single-file approach outweigh the tiny performance gain.

## Test protocol

```
# instantiate once, untimed, so that all derivations are already in /nix/store
nix-instantiate ./. -A emacsPackagesNg.melpaPackages >/dev/null

# drop all caches for cold test
sudo sh -c 'echo 3 >/proc/sys/vm/drop_caches'

# cold test once
command time nix-instantiate ./. -A emacsPackagesNg.melpaPackages >/dev/null

# warm test three times and take the worst time
command time nix-instantiate ./. -A emacsPackagesNg.melpaPackages >/dev/null
command time nix-instantiate ./. -A emacsPackagesNg.melpaPackages >/dev/null
command time nix-instantiate ./. -A emacsPackagesNg.melpaPackages >/dev/null
```

## Results

### One File
- cold: 131.03 s
- warm: 3.53 s

### Many Files
- cold: 131.99 s (+0.7%)
- warm: 3.63 s (+2.8%)

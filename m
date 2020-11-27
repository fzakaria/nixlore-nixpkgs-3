From: "alexanderkranga" <alexanderkranga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incompatible chrome and chromedriver
Date: Fri, 27 Nov 2020 10:02:48 +0000
Message-ID: <85629.c734753118@nixpkgs.nixlore.dev>
In-Reply-To: <85629@nixpkgs.nixlore.dev>
References: <85629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85629#issuecomment-734753118
X-GitHub-Login: alexanderkranga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos thank you for this pull request, I tested your change and all works good for me. Below are the steps I did to test it from my side:
1. Created this URL by using sha of your commit:
```https://github.com/NixOS/nixpkgs/archive/1179b29954de59f1057e6272c4b35ce38591a913.tar.gz```
2. Used this URL to start a nix-shell environment like this:
```nix-shell -p google-chrome chromedriver -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/1179b29954de59f1057e6272c4b35ce38591a913.tar.gz```
3. Executed my tests there, here is some output:
```
unpacking 'https://github.com/NixOS/nixpkgs/archive/1179b29954de59f1057e6272c4b35ce38591a913.tar.gz'...
11:47:49 these derivations will be built:
11:47:49   /nix/store/xx6yds6f2ba7riszfvifs19zx6bc5fzd-google-chrome-stable_87.0.4280.66-1_amd64.deb.drv
11:47:49   /nix/store/kzw4c2kmz88794h84iwigbaji4mcx7bn-google-chrome-87.0.4280.66.drv
...
11:48:35 copying path '/nix/store/q7n4jzldkz17b2fa5b2qmr83p0iw7366-chromedriver-87.0.4280.20' from 'https://cache.nixos.org'...
...
11:48:37 building '/nix/store/xx6yds6f2ba7riszfvifs19zx6bc5fzd-google-chrome-stable_87.0.4280.66-1_amd64.deb.drv'...
...
11:51:07     Starting ChromeDriver 87.0.4280.20 (c99e81631faa0b2a448e658c0dbd8311fb04ddbd-refs/branch-heads/4280@{#355}) on port 5717
11:51:07     Only local connections are allowed.
11:51:07     Please see https://chromedriver.chromium.org/security-considerations for suggestions on keeping ChromeDriver safe.
11:51:07     ChromeDriver was started successfully.
```

From my side I can confirm that your fix is working properly. Thank you so much!

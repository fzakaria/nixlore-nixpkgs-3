From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-url: URLs containing special characters are not supported
Date: Thu, 05 Feb 2015 04:44:27 +0000
Message-ID: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using either `nix-prefetch-url` or directly using `fetchurl` from withing a derivation, I get an error.

```
$ nix-prefetch-url http://www.youneedabudget.com/CDNOrigin/download/ynab4/liveCaptive/Win/YNAB%204_4.3.656_Setup.exe
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 20.1M  100 20.1M    0     0  2318k      0  0:00:08  0:00:08 --:--:-- 2529k
invalid character â%â in name âYNAB%204_4.3.656_Setup.exeâ at /run/current-system/sw/bin/nix-prefetch-url line 124.
```

It seems to have a hard time with the space character (`%20`). I also tried to replace the encoded
space with a normal space but it still fail.

Also, `wget` is perfectly capable of fetching the file. Browsers have no trouble either.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6165

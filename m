From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ripgrep 0.5.0 build broken on Darwin
Date: Fri, 17 Mar 2017 01:23:08 +0000
Message-ID: <23972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23972
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade breaks on darwin, apparently because a dependency download is expecting SSL certificates to live someplace that only occurs on Linux:

```
Using rust registry from /nix/store/4ihzgvxjxvaidg732i03rz48b2fiaqjy-rustRegistry-2017-03-13-e5b7b45
warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future
    Updating registry `file:///nix/store/4ihzgvxjxvaidg732i03rz48b2fiaqjy-rustRegistry-2017-03-13-e5b7b45`
 Downloading libc v0.2.21 (registry file:///nix/store/4ihzgvxjxvaidg732i03rz48b2fiaqjy-rustRegistry-2017-03-13-e5b7b45)
error: unable to get packages from source

Caused by:
  [77] Problem with the SSL CA cert (path? access rights?) (error setting certificate verify locations:
  CAfile: /etc/ssl/certs/ca-certificates.crt
  CApath: none)
builder for ‘/nix/store/vjkxdg2rkwzmncfpb13z9n1f2mbnfx50-ripgrep-0.5.0-fetch.drv’ failed with exit code 101
```

Due to 363cfbd23dd6653a12fd2a5deba97befe8816426

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23972

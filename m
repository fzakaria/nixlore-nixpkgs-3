From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.version test failures after update to perl 5.24.1
Date: Wed, 26 Apr 2017 11:32:48 +0000
Message-ID: <25242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25242
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Test failures that, apparently, should pass trivially.  For example:

```
#   Failed test '"$version" eq "v1.2.3_4"'
#   at t/coretests.pm line 351.
#          got: 'v1.2.3_4'
#     expected: 'v1.2.3_4'

#   Failed test '"$version" eq "v1.2.3_4" (from eval)'
#   at t/coretests.pm line 353.
#          got: 'v1.2.3_4'
#     expected: 'v1.2.3_4'
```

### Steps to reproduce

I bisected this down to being caused by https://github.com/NixOS/nixpkgs/commit/f78c0329340172aa0819d7a2fdc36b0a8fbb6d2a "perl: init 5.24.1 and set as default perl", so CC'ing @plumps & @Mic92.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25242

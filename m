From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver is broken on master
Date: Thu, 22 Feb 2018 14:09:24 +0000
Message-ID: <35301.c367691631@nixpkgs.nixlore.dev>
In-Reply-To: <35301@nixpkgs.nixlore.dev>
References: <35301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35301#issuecomment-367691631
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke with the update `rust: 1.22.1 -> 1.24.0`
```
f61e8d98ff7fbb049ddeea33742bb4b840dafbfa is the first bad commit
commit f61e8d98ff7fbb049ddeea33742bb4b840dafbfa
Author: Jörg Thalheim <Mic92@users.noreply.github.com>
Date:   Tue Feb 20 09:59:26 2018 +0000

     rust: 1.22.1 -> 1.24.0

:040000 040000 521ca4d4146d24dc66877b6c99db34af34f622aa 1aaab27b45ccc7c60d8c11f6e7f6e3ace93743ee M   pkgs
bisect run success
```
Found with `git bisect run nix-build . -A geckodriver`

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcsh: test suite failure
Date: Mon, 17 Jul 2017 11:26:31 +0000
Message-ID: <27134.c315729703@nixpkgs.nixlore.dev>
In-Reply-To: <27134@nixpkgs.nixlore.dev>
References: <27134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27134#issuecomment-315729703
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the failure in stable channel was caused by one of four commits. Excluding the security patches, we are left with
```
commit f4b4edc290377a402ad949c6c178785bebd6efe8
Author: Franz Pletz <fpletz@fnordicwalking.de>
Date:   Wed Jun 21 20:27:57 2017 +0200

    coreutils: fix tests depending on setuid/setgid bits
    
    (cherry picked from commit 6a850d2b11f22a22729b49f012fc26ff3c602f3f)
```
That is suspicious.

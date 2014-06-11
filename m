From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-core no longer provides 't1asm' => breaks lilypond => breaks asciidocFull
Date: Wed, 11 Jun 2014 05:06:56 +0000
Message-ID: <2890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2890
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent update from texlive-core-2013 to ..2014 update broke it. It was updated in commit 5100a2bbb315511ce8c1562ba65f621c8d249ec1, but doesn't build there. Commit 651595c96977b1f786bf8c5be5893c270bba38d3 (one day later) unbreaks texlive and is the first buildable commit with the 2014 version (where 't1asm' no longer exists in $out).

I searched online a bit and tried adding `--enable-t1utils` to configureFlags. It had no effect.

Where is 't1asm' supposed to come from now?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2890

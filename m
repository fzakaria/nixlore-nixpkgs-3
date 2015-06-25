From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix: removed recipient_delimiter support
Date: Thu, 25 Jun 2015 21:33:10 +0000
Message-ID: <8508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8508
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recipient_delimiter option got removed from the postfix service recently in [1](https://github.com/NixOS/nixpkgs/commit/88f4b75a00855c878624e465e1a83930aaa92858) by @peti . My setup depends on this feature and as far as I can tell it never got removed from postfix nor stopped working (at least for me).

From the diff I can see that the camel case variant recipientDelimiter was used in the old service file which is wrong. All names in postfix use an underscore—therefor recipient_delimiter should be valid as described in [2](http://www.postfix.org/postconf.5.html#recipient_delimiter). Postfix even widened its support this feature in 2.11.\* as reported in [3](http://www.postfix.org/announcements/postfix-2.11.0.html).

I am asking for some clearance—maybe I have missed some news on the postfix side. If just the camel case was was the issue I am happy to submit a new patch to fix this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8508

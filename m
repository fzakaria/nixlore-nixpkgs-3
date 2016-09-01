From: "despairblue" <despairblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't add Intl (icu) support to nodejs.
Date: Thu, 01 Sep 2016 13:09:35 +0000
Message-ID: <18191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18191
X-GitHub-Login: despairblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to build nodejs with Intl/icu support. 

I tried to let it download icu during the configure phase which failed. I suppose network requests are being blocked because they are side effects.

I also tried importing icu and using this one in configure, but that also failed because of weird configure flags that where generated (`shared-icu`)
### Steps to reproduce
#### Download ICU

Use [this commit](https://github.com/despairblue/nixpkgs/commit/be36046e76e2100c3ce6beded3280979272abdd0). This [branch](https://github.com/despairblue/nixpkgs/commits/nodejs-icu)
#### System ICU

Use [this commit](https://github.com/despairblue/nixpkgs/commit/cd13d939bf446882b29a80f13f2de3ceffbde4af). This [branch](https://github.com/despairblue/nixpkgs/tree/nodejs-icu2).
## Technical details
- System: 16.09pre89269.8512747 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre89269.8512747"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18191

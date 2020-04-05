From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change of acme certificate from simp_le to lego breaks workflow
Date: Sun, 05 Apr 2020 23:21:08 +0000
Message-ID: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The change from 19.09 to 20.03 (or unstable) breaks a potentially common workflow for certificate renewal:

- In simp_le age, each folder was named after the "name" attribute and was self-contained.
- In lego, a single folder /var/lib/acme/.lego/certificates contains all the generated certificates based on the *main domain name*

This leads to situations where previously valid certificates will become overriden silently by leg, for instance if two different certificates have the same "main domain" key: The first systemd job to run will have a valid certificate while the second one will get the other one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84409

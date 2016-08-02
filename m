From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "TOS hash mismatch" when using acme / simp_le / letsencrypt
Date: Tue, 02 Aug 2016 18:52:15 +0000
Message-ID: <17455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17455
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ACME certificates cannot be provisioned automatically, even though `letsencrypt` run in manual mode succeeds.

```
Aug 02 18:33:38 lanehoney.com acme-lanehoney.com-start[31014]: 2016-08-02 18:33:38,918:DEBUG:simp_le:1237: TOS hash: 6373439b9f29d67a5cd4d18cbc7f264809342dbf21cb2ba2fc7588df987a6221
Aug 02 18:33:38 lanehoney.com acme-lanehoney.com-start[31014]: TOS hash mismatch. Found: 6373439b9f29d67a5cd4d18cbc7f264809342dbf21cb2ba2fc7588df987a6221.
```
### Steps to reproduce

This seems to occur whenever allocating a new certificate, and possibly when renewing one.
## Technical details
- System: 16.09.git.982be4d (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.1168.44b1d6b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17455

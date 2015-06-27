From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git package can't find it's ssl certs or something
Date: Sat, 27 Jun 2015 23:09:42 +0000
Message-ID: <8534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8534
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git clone https://github.com/NixOS/nixpkgs.git
Cloning into 'nixpkgs'...
fatal: unable to access 'https://github.com/NixOS/nixpkgs.git/': SSL certificate problem: unable to get local issuer certificate
```

This is running under Ubuntu. I guess the local issuer certificate must have been in the nix store at some point for git to have built. I did do a garbage collection (unfortunately) before trying git so maybe the certificate-providing package gets garbage collected because it's a build dependency and not a runtime dependency.

This is from the channel, not github. Channel version is 2.4.1 and this repo has 2.4.4. I'm rebuilding to see if maybe it's already been fixed.
## update

I rebuilt from this repo and the problem persists. Strange since the package directory for git has all kinds of patches having to do with certificates.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8534

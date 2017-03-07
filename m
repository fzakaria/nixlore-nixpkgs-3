From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git SSL issues with recent Nix on darwin
Date: Tue, 07 Mar 2017 16:36:45 +0000
Message-ID: <23605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23605
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git pull
fatal: unable to access 'https://github.com/....git/': error setting certificate verify locations:
  CAfile: /etc/ssl/certs/ca-certificates.crt
  CApath: none
$ nix-env --version
nix-env (Nix) 1.11.7
$ which git
/Users/admin/.nix-profile/bin/git

```

Workaround:

```
$ SSL_CERT_FILE=$NIX_SSL_CERT_FILE git pull
```

cc @edolstra did we patch git?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23605

From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel --update buries SSL cert problems
Date: Wed, 04 Jan 2017 01:26:25 +0000
Message-ID: <21628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21628
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

Do a `nix-channel --update` when one of your channels has a bad SSL cert.

The diagnostic is:
```
nix-channel: unable to check ‘https://ci.monte-language.org/project/monte/channel/latest’
```

Using curl, I can see that the problem is:

```
$ curl https://ci.monte-language.org/project/monte/channel/latest
curl: (51) SSL: certificate subject name (hydra.matador.cloud) does not match target host name 'ci.monte-language.org'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21628

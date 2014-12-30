From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk: build failure
Date: Tue, 30 Dec 2014 15:20:56 +0000
Message-ID: <5511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5511
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openjdk-7u65b32 fails to built with the following error:

```
Error: time is more than 10 years from present: 1104530400000
java.lang.RuntimeException: time is more than 10 years from present: 1104530400000
    at build.tools.generatecurrencydata.GenerateCurrencyData.makeSpecialCaseEntry(GenerateCurrencyData.java:285)
    at build.tools.generatecurrencydata.GenerateCurrencyData.buildMainAndSpecialCaseTables(GenerateCurrencyData.java:225)
    at build.tools.generatecurrencydata.GenerateCurrencyData.main(GenerateCurrencyData.java:154)
```

NixOS version: 15.05.git.1a504e3

`nix.useChroot = true;` if that matters. My local systemtime is correct.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5511

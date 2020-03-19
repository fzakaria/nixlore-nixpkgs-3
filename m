From: "ebkalderon" <ebkalderon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling OpenSSL 1.1 is broken on most platforms
Date: Thu, 19 Mar 2020 07:27:51 +0000
Message-ID: <82924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82924
X-GitHub-Login: ebkalderon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It seems that OpenSSL 1.1 cannot be cross-compiled on most platforms on the current `HEAD` of Nixpkgs at the time of writing (`eb3e75e78832461c2462b9a5280b8a19cfc5246b`).

I haven't been able to confirm whether cross-compiling OpenSSL 1.0.2 works, but given that the package is labeled insecure and is EOL'ed, I didn't attempt to investigate.

**To Reproduce**

Given the following Nix expression:
```nix
{
  system ? builtins.currentSystem,
  crossSystem ? null,
}:
with import <nixpkgs> { inherit system crossSystem; };
openssl
```
And the following build command:
```bash
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/eb3e75e78832461c2462b9a5280b8a19cfc5246b.tar.gz
```
I can confirm the following results:

`system` | `crossSystem` | Result
----|----|----
`x86_64-linux` | `null` | Works
`x86_64-darwin` | `null` | Works
`x86_64-linux` | `musl64` | Works
`x86_64-darwin` | `musl64` | Fails
`x86_64-linux` | `gnu64` | Fails
`x86_64-darwin` | `gnu64` | Fails

**Expected behavior**

I expected all tested combinations above (except perhaps `crossSystem = gnu64`) to succeed on both Linux and Darwin.

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixpkgs-19.09pre192418.e19054ab3cd"`
 - channels(eyalkalderon): `"nixpkgs-20.09pre215991.93ba4ecd586"`
 - nixpkgs: `/Users/eyalkalderon/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ openssl, openssl_1_1 ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82924

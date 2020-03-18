From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MultiMC SSL is broken
Date: Wed, 18 Mar 2020 14:49:19 +0000
Message-ID: <82856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82856
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
MultiMC is unable to verify SSL certificates. This makes the program useless, as verification cannot be disabled and the program must be able to retrieve https resources.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch the program.
2. Either add a new instance or look at stdout.

**Expected behavior**
Everything works.

**Screenshots**
![image](https://user-images.githubusercontent.com/8355305/76973100-dd7e0d00-6905-11ea-994a-eb9b3dc2c2dc.png)


**Additional context**
```
    0.396 C Download "https://files.multimc.org/translations/index_v2.json" SSL Error # 1  :  "The issuer certificate of a locally looked up certificate could not be found"
    0.396 C Certificate in question:
 "Certificate:\n    Data:\n        Version: 3 (0x2)\n        Serial Number:\n            0f:f3:e6:16:39:aa:3d:1a:12:65:f4:1f:8b:34:e5:b6\n        Signature Algorithm: sha256WithRSAEncryption\n        Issuer: C=IE, O=Baltimore, OU=CyberTrust, CN=Baltimore CyberTrust Root\n        Validity\n            Not Before: Oct 14 12:00:00 2015 GMT\n            Not After : Oct  9 12:00:00 2020 GMT\n        Subject: C=US, ST=CA, L=San Francisco, O=CloudFlare, Inc., CN=CloudFlare Inc ECC CA-2\n        Subject Public Key Info:\n            Public Key Algorithm: id-ecPublicKey\n                Public-Key: (256 bit)\n                pub:\n                    04:d1:56:f4:9c:b6:e4:31:a0:f5:a4:52:cf:e3:9a:\n                    7a:86:ff:f2:86:b2:5e:cc:b5:59:cc:11:c7:4e:dd:\n                    64:fd:55:9c:60:e3:a0:4b:d9:78:54:ff:48:50:ba:\n                    a2:e1:a1:58:75:8f:c7:60:37:44:16:4d:55:99:ec:\n                    ee:d4:33:7a:23\n                ASN1 OID: prime256v1\n                NIST CURVE: P-256\n        X509v3 extensions:\n            X509v3 Basic Constraints: critical\n                CA:TRUE, pathlen:0\n            X509v3 Key Usage: critical\n                Digital Signature, Certificate Sign, CRL Sign\n            Authority Information Access: \n                OCSP - URI:http://ocsp.digicert.com\n\n            X509v3 CRL Distribution Points: \n\n                Full Name:\n                  URI:http://crl3.digicert.com/Omniroot2025.crl\n\n            X509v3 Certificate Policies: \n                Policy: X509v3 Any Policy\n                  CPS: https://www.digicert.com/CPS\n\n            X509v3 Subject Key Identifier: \n                3E:74:2D:1F:CF:45:75:04:7E:3F:C0:A2:87:3E:4C:43:83:51:13:C6\n            X509v3 Authority Key Identifier: \n                keyid:E5:9D:59:30:82:47:58:CC:AC:FA:08:54:36:86:7B:3A:B5:04:4D:F0\n\n    Signature Algorithm: sha256WithRSAEncryption\n         38:5f:a7:ff:fc:85:f2:73:32:e4:d5:a3:89:99:96:60:af:32:\n         c1:03:b3:65:df:be:1e:03:ca:a5:ed:85:b2:8f:af:4b:8c:73:\n         8f:2a:8c:a9:00:0e:01:24:17:f7:ec:52:85:76:c8:e5:1c:79:\n         ca:c3:17:87:50:b6:04:33:36:9e:2a:9e:18:17:96:32:12:af:\n         43:cc:57:18:de:db:c7:d8:88:25:83:e5:ca:06:25:31:fd:bd:\n         5d:48:3b:51:01:dd:2c:14:c7:c1:60:51:e9:95:01:d8:b2:33:\n         56:0e:47:66:8d:6c:cd:af:f9:85:d9:eb:1c:47:47:88:34:e8:\n         f0:fa:c2:ab:4f:69:4e:09:59:d4:57:c6:cc:c1:c8:e3:e6:19:\n         c1:58:38:52:e2:e2:83:85:de:22:34:dc:3f:a6:f7:af:24:bc:\n         e0:6f:c0:ab:68:2d:52:c7:6b:05:57:2c:42:1b:2d:48:87:03:\n         0c:90:ab:48:48:a9:28:be:34:8a:fb:ba:ed:f4:60:99:1d:15:\n         78:11:aa:d9:6d:53:7f:69:28:bc:b7:6b:20:76:7f:a0:55:03:\n         71:79:f5:67:a7:b0:a0:0a:17:57:b2:00:a9:ad:cf:ff:67:8c:\n         3e:26:e5:a7:24:bc:c2:6f:10:e8:89:c6:70:a5:d2:1f:80:ed:\n         0d:3f:27:13\n"
    0.396 C Failed  "https://files.multimc.org/translations/index_v2.json"  with reason  QNetworkReply::SslHandshakeFailedError
    0.396 D Download failed in previous step: "https://files.multimc.org/translations/index_v2.json"
    0.396 C Task "NetJob(Translations Index)" failed:  "Job 'Translations Index' failed to process:\nhttps://files.multimc.org/translations/index_v2.json"
    0.396 C Translations Index Download Failed: "Job 'Translations Index' failed to process:\nhttps://files.multimc.org/translations/index_v2.json"
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.5, NixOS, 20.09pre214390.ea79a830dcf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"unstable-20.09pre214390.ea79a830dcf, nixos-20.09pre214390.ea79a830dcf"`
 - channels(leo60228): `"nixos-19.09-19.09.2222.bcc922cea19, unstable-20.09pre216190.6b6f9d769a5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: multimc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82856

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromBitbucket: url split in two when there is a space in rev
Date: Sun, 24 Sep 2017 11:29:13 +0000
Message-ID: <29733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29733
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm currently writing a derivation for QMapShack:
```
stdenv.mkDerivation rec {
  name = "QMapShack-${version}";
  version = "1.9.1";

  src = fetchFromBitbucket {
    owner = "maproom";
    repo = "qmapshack";
    rev = "V ${version}";
    sha256 = "1yswdq1s9jjhwb3wfiy3kkiiaqzagw28vjqvl13jxcnmq7y763sr";
  };
}
```
The important part is that `rev = "V 1.9.1"` (with a space).
When I try to build this package, two urls are downloaded:
```
trying https://bitbucket.org/maproom/qmapshack/get/V
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 

trying 1.9.1.tar.gz
```
I tried to find an error in `fetchFromBitbucket`, `fetchzip` and `fetchurl` but I really have no idea where the url is split in two.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29733

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Source can't get extracted when git tag contains /
Date: Mon, 06 Jan 2020 03:31:35 +0000
Message-ID: <77004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77004
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When a git tag contains a `/`, the downloaded archive has no extension and can't get extracted.

```
trying https://salsa.debian.org/api/v4/projects/debian%2Fanarchism/repository/archive.tar.gz?sha=debian/15.1-11
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 7871k  100 7871k    0     0  2567k      0  0:00:03  0:00:03 --:--:-- 2567k
unpacking source archive /build/15.1-11
do not know how to unpack source archive /build/15.1-11
```

It's not a problem when the commit id is used.

```
trying https://salsa.debian.org/api/v4/projects/debian%2Fanarchism/repository/archive.tar.gz?sha=25db98f85bc764cd4f37e15aac0ca305adb62633
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 7869k    0 7869k    0     0  2383k      0 --:--:--  0:00:03 --:--:-- 2383k
unpacking source archive /build/archive.tar.gz?sha=25db98f85bc764cd4f37e15aac0ca305adb62633
```

**To Reproduce**

```
{ stdenv, fetchFromGitLab }:

stdenv.mkDerivation rec {
  pname = "anarchism";
  version = "15.1-11";

  src = fetchFromGitLab {
    domain = "salsa.debian.org";
    owner = "debian";
    repo = pname;
    rev = "debian/${version}";
    sha256 = "146pra7dcpbdikjfsk2j37g873vdf8f2y82mg875k7vp9n97n25l";
  };
...
```

**Expected behavior**
`fetchFromGitLab` takes care of download in a form that can be used in unpack phase.

**Additional context**
Probably also happens with fetchFromGitHub and others...

**Metadata**
nixpkgs master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77004

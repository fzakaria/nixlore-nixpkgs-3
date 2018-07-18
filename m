From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchPypi can result in 404 CURL errors
Date: Wed, 18 Jul 2018 06:32:33 +0000
Message-ID: <43721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43721
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to use `fetchPypi` on `image-match` https://pypi.org/project/image-match/ results in:

```
trying https://pypi.io/packages/source/i/image-match/image-match-1.1.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122  100   122    0     0   1876      0 --:--:-- --:--:-- --:--:--  1876
100   282  100   282    0     0    744      0 --:--:-- --:--:-- --:--:--   744
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
```

Example expression:

```nix
{
  pkgs ? import ./pkgs.nix
}:
  with pkgs;
  let
    python = python36;
  in
    python.pkgs.buildPythonPackage rec {
      pname = "image-match";
      version = "1.1.2";

      src = python.pkgs.fetchPypi {
        inherit pname version;
        sha256 = "0dxbbb63bkqp1jhwxpsw9398n5h213rh00q622bippvrzynm3i9n";
      };

      propagatedBuildInputs = (with python.pkgs; [
        scikitimage
        six
      ]);

      doCheck = false;
    }
```

I don't think the upstream files.pythonhosted.org is reliable.

### Steps to reproduce

`nix-build`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.6, Form Bay ML, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43721

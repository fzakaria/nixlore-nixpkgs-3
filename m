From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python36.pkgs.simplejson build fails on macOS
Date: Sun, 28 May 2017 07:15:34 +0000
Message-ID: <26171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26171
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

matplotlib-2.0.2 gets about halfway through its build and fails an assertion test due to floating point rounding error. 

All other tests are completely fine up until then. Unfortunately I simply don't know how to override the test in this case. 

`packageOverrides = pkgs: with pkgs; {
    myPythonEnv = python36.withPackages(ps: with ps; [numpy astropy ipython scipy cython matplotlib]);

};`

### Steps to reproduce

Build matplotlib or specify it as input to python35/python36 build.


## Technical details

* System: macOS Sierra 10.12.5
* Nix version: nix-1.11.7
* Nixpkgs version: "17.09pre108026.7596d21f69"
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26171

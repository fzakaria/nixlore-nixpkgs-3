From: "smurfless1" <smurfless1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pants: No module named 'wheel.install'
Date: Tue, 20 Aug 2019 20:50:52 +0000
Message-ID: <67122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67122
X-GitHub-Login: smurfless1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to use pants on OS X with error "No module named 'wheel.install'"

**To Reproduce**
Steps to reproduce the behavior:
Install pants 1.8 using home page curl, chmod +x instructions.
./pants generate-pants-ini

**Expected behavior**
generate a pants ini

**Screenshots**
```$ ./pants generate-pants-ini
timestamp: 2019-08-20T13:44:53.734968
Exception caught: (builtins.ModuleNotFoundError) (backtrace omitted)
Exception message: No module named 'wheel.install'
```

**Additional context**
I cleared the ~/.cache directory and get the same problem every time. 
Homebrew installations of python3 are present, but not active at the time of pants install.
Trying with homebrew python3 was no different.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
"command not found"

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67122

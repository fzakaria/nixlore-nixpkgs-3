From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nsjail refers to missing binaries
Date: Tue, 04 Dec 2018 05:36:57 +0000
Message-ID: <51496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51496
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nsjail tries to execute /usr/bin/newgidmap and /usr/bin/newuidmap

### Steps to reproduce

run nsjail with the -U or -G command.
From the source code:
```
user.cc:        std::vector<std::string> argv = {"/usr/bin/newgidmap", std::to_string(pid)};
user.cc:        std::vector<std::string> argv = {"/usr/bin/newuidmap", std::to_string(pid)};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51496

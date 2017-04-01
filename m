From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: use environment variable for script name
Date: Sat, 01 Apr 2017 08:17:28 +0000
Message-ID: <24525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24525
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Interpreters like Python do not support `exec -a` for setting the name of a script. For Python we currently inject a line in scripts that hardcodes the path to the original script. This works well in case the script is called and used from its original store path. However, if we wrap it again (e.g. with `python.buildEnv`) and the script calls itself, it will call itself in the original store path, and not via the one at the new wrapped path.

## Proposal

Instead of hardcoding the absolute path we could let it check for an environment variable, e.g. `NIX_SCRIPT_NAME` or `NIX_PYTHON_NAME`. We can then pass this environment variable with `set` with the wrapper.

cc @abbradar 

---

By the way, I've started [writing](https://gist.github.com/FRidh/c3e974e34eac738405af699786b462d5) some things about the current Python infra, what the issues are, what we should support and what direction we could take. Its still very much WIP.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24525

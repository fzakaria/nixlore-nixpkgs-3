From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove double wrapping from Python packaging
Date: Fri, 22 Mar 2019 17:39:43 +0000
Message-ID: <58130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58130
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, for Python applications that drop Python scripts in /bin, we use wrap-python.nix https://github.com/NixOS/nixpkgs/blob/19.03-beta/pkgs/development/interpreters/python/wrap-python.nix to set up their dependencies.

Long story short, we:
1. Prefix the script with a snippet of Python that sets up sys.path, then we
2. Rename the script to .$scriptname-wrapped and create a new bash script at $scriptname, which sets up PATH, sets PYTHONNOUSERSITE, and execs the original script.

However, this is unnecessary: We can set up PATH directly from Python as part of the same snippet prefixed to the script, and avoid the indirection entirely. We can leave the script at $scriptname, instead of having to rename it to .$scriptname-wrapped and wrap it with a bash script.

Not only does this reduce the amount of wrapping we're doing, it also fixes something of a compatibility issue: We're currently setting sys.argv[0] (in the prefixed Python snippet) to point to the wrapper bash script. Presumably, we're doing this so that executable names calculated from basename(sys.argv[0]) look fine. But normally, sys.argv[0] points to a Python file, which some scripts use to re-exec themselves with "sys.executable sys.arvgv[0]". That currently breaks for us, but would work fine if we removed the double wrapping.

One possible issue: PYTHONNOUSERSITE=1 is set by the bash script. We can set this by passing -s on the Python shebang command line instead. We might need to detect the situation where there are already options passed as part of the shebang, since only one argument can be passed in the shebang, and we'd need to either merge the -s with those arguments, or fall back to using a bash wrapper to set PYTHONNOUSERSITE.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58130

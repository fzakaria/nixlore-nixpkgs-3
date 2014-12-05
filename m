From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] updated dmtcp major versions
Date: Fri, 05 Dec 2014 05:01:26 +0000
Message-ID: <5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5229
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default [dmtcp](http://dmtcp.sourceforge.net) should really be updated to a more recent version, as it is now a major version behind (and more). I'm a nix newbie, but I needed to use this soon so it seemed like a good chance to test out nix-build. So there are a few possible issues:
- My new `--replace` commands may or may not be working correctly. Without these, a python expression trying to access `$USER`  (e.g. `os.environ['USER']`) fails; it seems like `USER` is not being set correctly in the build environment. I attempted to hardcode it to the first build user for now (I guess this would work if it is possible to disable parallel builds). However, I have not checked that this works correctly because specifying `nix-build -A -K dmtcp` does not seem to leave the directory around, even though it now fails much later in the check phase.
- Five out of forty checks will still fail if `doCheck = true`. I haven't investigated these yet, but dmtcp seems to work well enough in general. I will try to investigate these more. Part of the problem could be I'm running in virtualbox for the moment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5229
base-commit: 73651e6c017c371b44346acf46d3e8586c3d2e39

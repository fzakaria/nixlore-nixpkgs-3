From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Sun, 06 Apr 2014 11:20:07 +0000
Message-ID: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A stdenv derivation replaces shebang line in shell scripts during `fixupPhase`. Current strategy is that when this meets `#!/usr/bin/env (interpreter command)`, it replaces the whole line with actual command for the interpreter. Therefore, for example, the first line of a python script starting with   

```
#!/usr/bin/env python
```

is changed to

```
#!/nix/store/....-python-2.7.6-wrapper/bin/python
```

This works in linux systems, but does not work on BSD flavored systems   like OS X since they do not allow another shell script to play a role as an interpreter.
A relevant link is here:
http://www.in-ulm.de/~mascheck/various/shebang/#interpreter-script

I suggest to keep `/usr/bin/env` as `/nix/store/...-coreutils-../bin/env` when being replaced by `patchShebangs` during `fixupPhase`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2146

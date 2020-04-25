From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git man page references files that do not exist
Date: Sat, 25 Apr 2020 19:35:43 +0000
Message-ID: <86022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86022
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I see the following near the end of the output of `man 1 git`:

    NOTES
            1. Git User’s Manual
               file:///nix/store/87q13rjbf4v6n8qc3wh8ric207w33zxp-git-2.26.1/share/doc/git/user-manual.html

            2. Trace2 documentation
               file:///nix/store/87q13rjbf4v6n8qc3wh8ric207w33zxp-git-2.26.1/share/doc/git/technical/api-trace2.html

            3. Git concepts chapter of the user-manual
               file:///nix/store/87q13rjbf4v6n8qc3wh8ric207w33zxp-git-2.26.1/share/doc/git/user-manual.html#git-concepts

            4. howto
               file:///nix/store/87q13rjbf4v6n8qc3wh8ric207w33zxp-git-2.26.1/share/doc/git/howto-index.html

            5. Git API documentation
               file:///nix/store/87q13rjbf4v6n8qc3wh8ric207w33zxp-git-2.26.1/share/doc/git/technical/api-index.html

            6. git@vger.kernel.org
               mailto:git@vger.kernel.org

            7. git-security@googlegroups.com
               mailto:git-security@googlegroups.com


But note of the files referenced exist. The .../share/doc/git directory only contains `git-subtree.html`.

**To Reproduce**

Steps to reproduce the behavior:
1. In a nixpkgs checkout (verified at 6a627c41 on master branch) run `nix-build -o git -A git`. (I also observe the problem with `gitFull`.)
2. `man man -M git/share/man 1 git`

(Alternatively, just `man git`, but these instructions should help reproduce if it turns out the behaviour is different at different revisions.)

**Expected behavior**
Any files referenced should exist. My own preference would be for the documentation to be installed at those local paths as promised, but failing that, it would be better to point to a website.

**Notify maintainers**
@globin @wmertens 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

     - system: `"x86_64-linux"`
     - host os: `Linux 5.4.33, NixOS, 20.03.1445.95b9c99f6d0 (Markhor)`
     - multi-user?: `yes`
     - sandbox: `yes`
     - version: `nix-env (Nix) 2.3.4`
     - channels(james): `""`
     - channels(root): `"nixos-20.03.1445.95b9c99f6d0"`
     - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86022

From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scalafmt: 0.6.8 -> 1.3.0
Date: Fri, 08 Dec 2017 08:53:21 +0000
Message-ID: <32442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32442
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Scalafmt does no longer (already pretty long :D) package a fat-jar, which required a larger change to fetch all `jar` dependencies via nix, before we could use the newer versions.

I finally came around to creating a script that automates the creation of a file `support.nix` which lists all of them and fetches them using `fetchMavenArtifact`: https://gist.github.com/markus1189/e48f8bbaa63b1272d39d74c498116003.

With that I updated the the build to version 1.3.0.

Question: I saw that it should be enough to add the `fetchMavenArtifact` results to the buildInputs, but it seems like they never got added to the `CLASSPATH` (as tested via `echo $CLASSPATH` inside the builder).  That's why I added them manually in the `makeWrapper`, but if there is an easier way let me know.

/cc @olafurpg FYI :)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
### 24 Pull Requests (https://24pullrequests.com) ###
![https://24pullrequests.com](https://24pullrequests.com/assets/logo-8a77737f86fec8def19a1c9a605c9841dbd44e59f243ed3bf64bbdf3214d6fa1.png
)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32442
base-commit: b459c8475c58f7c8d529ebeadcbebbfe00ddf6eb

From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimPlugins.coc-*: add npm dependencies
Date: Sat, 14 Mar 2020 12:58:39 +0000
Message-ID: <82578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82578
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These plugins do not work, without having the npm package, as it needs to be build beforehand.

###### Things done
Added all the npm packages that exists for the plugins.

Small snippets used at the bottom.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

# Things used to generated this
Find all current packages
```
$ cat pkgs/misc/vim-plugins/generated.nix | grep 'pname = "coc-' | sed -E 's/.*pname = "([^"]+)";/\1/g'
```
Output this to a file coc-vimplugins.txt.
```
#!/usr/bin/env bash
while read in; do
	curl --silent "https://www.npmjs.com/search?q=$in" | grep -i '0<!-- --> packages found' > /dev/null
	if [ $? -ne 0 ]; then
		echo $in
	#else
		#echo $in does not exists
	fi
done
```
OUtput to new file, then `cat coc-vimplugins-npm.txt | xargs -I "{}" echo ', "{}"'`, and add to node-packagesv10.json.

Now override them all in vim-plugins-overrides.nix.
```
cat coc-vimplugins-npm.txt | xargs -I "{}" printf '  {} = buildVimPluginFrom2Nix {\n    pname = "{}";\n    version = nodePackages.{}.version;\n    src = "${nodePackages.{}}/lib/node_modules/{}";\n  };\n\n'
```
@adisbladis go go! ;)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82578
base-commit: 80a3dbcdd28033a5f7581b8180add7598372b687

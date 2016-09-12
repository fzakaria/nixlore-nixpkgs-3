From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Use mkEnableOption throughout Nixos where appropriate
Date: Mon, 12 Sep 2016 05:53:00 +0000
Message-ID: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

From #18524:

> Many, many services use the following snippet:
>
> ``` nix
>       enable = mkOption {
>         default = false;
>         type = types.bool;
>         description = ''
>           Whether to enable Mopidy, a music player daemon.
>         '';
>       };
> ```
>
> That's why `mkEnableOption` was created!
>
> ``` nix
>   mkEnableOption = name: mkOption {
>     default = false;
>     example = true;
>     description = "Whether to enable ${name}.";
>     type = lib.types.bool;
>   };
> ```
I wrote this script:
``` bash
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p ag

git checkout master nixos/modules/
cd "nixos/modules"

# Loop through files with "enable = mkOption"
for file in $(IFS=\n ag -l "enable = mkOption"); do
  # This line will exit 0 if the default for "enable" is false.
  if perl -0777 -e 'exit 1 if (<STDIN> =~ m/.+?enable\s+=\s+mkOption\s+{(.|\n)+?default\s+=\s+true;(.|\n)+?};/)' < "$file"; then
    # This line will replace
    # enable = mkEnableOption "Foobar, the baz";
    # with
    # enable = mkEnableOption "Foobar, the baz";
    perl -0777 -p -i -e 's/(.+?)enable\s+?=\s+?mkOption\s+?\{.+?enable ([^\n]+?)\..+?};/\1enable = mkEnableOption "\2";/igs' "$file"
  fi
done

cd ../../
# Loop through the modified files and confirm the diffs
for file in $(git status --porcelain | awk 'match($1, "M"){print $2}'); do
  echo "----------------------------------------------------"
  echo "Does the diff look ok for $file?"
  echo "----------------------------------------------------"
  git --no-pager diff master "$file"
  read -r -p "[y/N]: " response
  case $response in
    [yY][eE][sS]|[yY])
      git add "$file"
      tmp=${file%.nix}
      name=${tmp##*/}
      git commit -m "$name module: use mkEnableOption"
      ;;
    *)
      git checkout master "$file"
      ;;
  esac
done
```
I was conservative, and only accepted diffs where the description was close to exactly the same. I've also broken it up into a commit per file, which will allow for easier reverting (without redoing all this work), should a problem arise.

Next steps would be to review the diffs where the script broke/did not correctly fill in the description, and manually change those to use `mkEnableOption`.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18526
base-commit: 8d8f57d4aa8bf0aa3b7301a751b5240646981e42

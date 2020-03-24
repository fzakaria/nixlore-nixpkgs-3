From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow installShellCompletion to read from stdin or program output
Date: Tue, 24 Mar 2020 12:23:32 +0000
Message-ID: <83284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83284
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I already mentioned in https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-602305583, I would like to propose changing `installShellCompletion` to be able to somehow read the completions from the output of a program.
In [kitty](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/kitty/default.nix) the code for installing the completions looks something like this:
```bash
mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
"$out/bin/kitty" + complete setup zsh > "$out/share/zsh/site-functions/_kitty"
"$out/bin/kitty" + complete setup fish > "$out/share/fish/vendor_completions.d/kitty.fish"
"$out/bin/kitty" + complete setup bash > "$out/share/bash-completion/completions/kitty.bash"
```
It could currently be rewritten as
```bash
mkdir 'completions'
"$out/bin/kitty" + complete setup zsh > 'completions/_kitty'
"$out/bin/kitty" + complete setup fish > 'completions/kitty.fish'
"$out/bin/kitty" + complete setup bash > 'completions/kitty.bash'

installShellCompletion --zsh 'completions/_kitty'
installShellCompletion --fish 'completions/kitty.fish'
installShellCompletion --bash 'completions/kitty.bash'
```
to use installShellCompletion. This is much more verbose than before. I propose adding the possibility of making `installShellCompletion` read stdin. The above code could then be written as follows for example:
```bash
"$out/bin/kitty" + complete setup zsh | installShellCompletion --zsh --name _kitty -
"$out/bin/kitty" + complete setup fish | installShellCompletion --fish --name kitty.fish -
"$out/bin/kitty" + complete setup bash | installShellCompletion --bash --name kitty.bash  -
```
@lilyball proposed something like this instead:
```bash
installShellCompletion \
  --zsh --name _kitty --exec “$out/bin/kitty + complete setup zsh” \
  --fish --name kitty.fish --exec “$out/bin/kitty + complete setup fish” \
  --bash --name kitty.bash --exec “$out/bin/kitty + complete setup bash”
```
I don't really care which of the two ways might be implemented.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83284

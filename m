From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvfs should hardcode references to gio
Date: Tue, 16 Oct 2018 09:52:14 +0000
Message-ID: <48547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48547
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
All files in the bin directory are scripts that emit a warning and then call out to gio. Here is gvfs-info:

```
#!/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh

replacement="gio info"
help="gio help info"

>&2 echo "This tool has been deprecated, use '$replacement' instead."
>&2 echo "See '$help' for more info."
>&2 echo

if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
  exec $help "$@:2"
else
  exec $replacement "$@"
fi
```
If `gio` is not in $PATH this fails. The gio executable is found in `${pkgs.glib.dev}/bin` and I suggest that we hardcode these references into those scripts.

### Steps to reproduce
Call gvfs-info and see it fail without gio in $PATH.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.13, NixOS, 18.09.git.4272527 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09beta446.ef450efb9df, nixos-unstable-19.03pre153158.7df10f388da"`
 - nixpkgs: `/nix/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48547

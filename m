From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrome-gnome-shell: gobject `__main__+ChromeGNOMEShell' doesn't support property `application_id'
Date: Wed, 13 May 2020 13:50:56 +0000
Message-ID: <87740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87740
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to use `chrome-gnome-shell` and I get this exception in the browser console:
```
stderr output from native app org.gnome.chrome_gnome_shell: /nix/store/xswsy4dys3ysgpn6ixwsn5179ai6irg6-python3.7-pygobject-3.34.0/lib/python3.7/site-packages/gi/types.py:220: Warning: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
stderr output from native app org.gnome.chrome_gnome_shell:   _gi.type_register(cls, namespace.get('__gtype_name__'))
stderr output from native app org.gnome.chrome_gnome_shell: /nix/store/xswsy4dys3ysgpn6ixwsn5179ai6irg6-python3.7-pygobject-3.34.0/lib/python3.7/site-packages/gi/types.py:220: Warning: g_param_spec_pool_insert: assertion 'pool != NULL' failed
stderr output from native app org.gnome.chrome_gnome_shell:   _gi.type_register(cls, namespace.get('__gtype_name__'))
stderr output from native app org.gnome.chrome_gnome_shell: Traceback (most recent call last):
stderr output from native app org.gnome.chrome_gnome_shell:   File "/nix/store/1vz9z5p2bzi11fwsg5fzlg0hk8mlzbzl-chrome-gnome-shell-10.1/bin/.chrome-gnome-shell-wrapped", line 585, in <module>
stderr output from native app org.gnome.chrome_gnome_shell:     app = ChromeGNOMEShell(run_as_service)
stderr output from native app org.gnome.chrome_gnome_shell:   File "/nix/store/1vz9z5p2bzi11fwsg5fzlg0hk8mlzbzl-chrome-gnome-shell-10.1/bin/.chrome-gnome-shell-wrapped", line 63, in __init__
stderr output from native app org.gnome.chrome_gnome_shell:     else Gio.ApplicationFlags.IS_LAUNCHER | Gio.ApplicationFlags.HANDLES_OPEN
stderr output from native app org.gnome.chrome_gnome_shell: TypeError: gobject `__main__+ChromeGNOMEShell' doesn't support property `application_id'
```
I reported this upstream at https://github.com/nE0sIghT/chrome-gnome-shell-mirror/issues/106 and the maintainer seems to think it is a NixOS bug.

**To Reproduce**
I am using `firefox-nightly-bin`, to which I have hackishly added the native-messaging manifest using `ln -sf (nix-build '<nixpkgs>' -A chrome-gnome-shell)/lib/mozilla/native-messaging-hosts/org.gnome.chrome_gnome_shell.json ~/.mozilla/native-messaging-hosts/`. When I go to `https://extensions.gnome.org/local/`, I see "An unexpected error occurred" in the webpage and the exception in the browser console.

**Expected behavior**
A successful webpage showing me the extensions I have installed.

**Additional context**
I can reproduce this stack trace by running the program at the command line.

**Notify maintainers**
@hedning @jtojnar @worldofpeace

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.30, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(ethan): `""`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - chrome-gnome-shell
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87740

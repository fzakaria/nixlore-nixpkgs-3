From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to reset password from Spotify app
Date: Sat, 27 Apr 2019 05:42:30 +0000
Message-ID: <60306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60306
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When pressing reset password button, nothing happens. When running Spotify from command line, these errors occurs:

```bash
/nix/store/9iyjbk83bi8fn4ydf9v2hjasgy33nv3m-curl-7.64.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
[0427/071846.984588:ERROR:sandbox_linux.cc(379)] InitializeSandbox() called with multiple threads in process gpu-process
```
People can always reset their password through the web site, so I guess this issue is not too severe though ..

### Steps to reproduce

Open the Spotify app, without being already logged in

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev
copying path '/nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.110, NixOS, 18.09.2474.222950952f1 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2474.222950952f1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60306

From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?idea-ultimate:_cannot_create_directory_=E2=80=98/nix/store/a7x1?= =?utf-8?q?6dw57q0q99yddady95a7z76qbkjb-idea-ultimate-2018.3.4/idea-ultima?= =?utf-8?q?te-2018.3.4/plugins/terminal/.cache=E2=80=99:_Read-only_file_sy?= =?utf-8?q?stem?=
Date: Fri, 05 Apr 2019 08:24:28 +0000
Message-ID: <58998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58998
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

IntelliJ `idea-ultimate` prints the following to the integrated terminal window.

    mkdir: cannot create directory ‘/nix/store/a7x16dw57q0q99yddady95a7z76qbkjb-idea-ultimate-2018.3.4/idea-ultimate-2018.3.4/plugins/terminal/.cache’: Read-only file system

It does not seem to have any adverse effects to functionality, as far as I can tell.

### Steps to reproduce

Open `idea-ultimate` and open the integrated terminal window. See the error message.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.106, NixOS, 19.03beta171746.f00bd2260a9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03beta171746.f00bd2260a9, nixos-hardware"`
 - channels(jdanek): `"nixos-19.09pre173080.1222e289b50"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58998

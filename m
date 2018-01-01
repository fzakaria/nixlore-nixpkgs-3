From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GSettings schema of installed software not available to gsettings program or dconf-editor
Date: Mon, 01 Jan 2018 16:29:43 +0000
Message-ID: <33277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33277
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ gsettings list-schemas | grep -i gedit
$ 
```

I have also notices that `/nix/store/k5zrf5gz97938mymfsawgfncyyv1caly-gedit-3.22.1/share` is not in the `XDG_DATA_DIRS` environment variable, it may be the cause of all this.

I started a discussion about a similar topic on the mailing list, however please note this is not the same. I am now running NixOS unstable. On 17.09, the gsettings schemas were not overriden correctly. Here, the schema for gedit is "not there". The other schema I had problem with (Tilix) is now okay. This issue looks specific to gedit.

### Steps to reproduce

Install gedit. Try the aforementioned command.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 18.03.git.0bbf671 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33277

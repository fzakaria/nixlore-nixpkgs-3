From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-collect-garbage doesn't recognise --print-*
Date: Tue, 06 Oct 2015 11:41:05 +0000
Message-ID: <10252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10252
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Bug:**
`nix-collect-garbage` does not recognise --print-roots, --print-live, --print-dead.

**Tested version:** Nix 1.10 on Debian Jessie (`nix-env (Nix) 1.10`)

**Solution:**
Either make nix-collect-garbage recognize the --print-parameters or fix
the documentation.

**Details:**
nix-collect-garbage --help says:

```
SYNOPSIS
   nix-collect-garbage [--delete-old] [-d] [--delete-older-than period] [--print-roots |
                       --print-live | --print-dead | --delete] [--dry-run]
```

But --print-\* are not recognized:

```
$ nix-collect-garbage --print-roots
error: unrecognised option ‘--print-roots’
Try ‘nix-collect-garbage --help’ for more information.

$ nix-collect-garbage --print-live
error: unrecognised option ‘--print-live’
Try ‘nix-collect-garbage --help’ for more information.

$ nix-collect-garbage --print-dead
error: unrecognised option ‘--print-dead’
Try ‘nix-collect-garbage --help’ for more information.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10252

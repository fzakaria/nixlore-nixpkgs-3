From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong resynthesizer Gimp plugin is used by default
Date: Sun, 12 May 2019 05:48:20 +0000
Message-ID: <61341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61341
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I install all Gimp plugins, an old and badly working resynthesizer (v 0.16) is used instead of the current working version (2.x).

(See: https://github.com/bootchk/resynthesizer/issues/63#issuecomment-491502679)

### Steps to reproduce

Install `gimp-with-plugins`. Using resynthesizer (e.g., heal selection) in Gimp seems to trigger version 0.16 resynthesizer. If I modify nixpkgs so that I just remove the version 0.16 from nixpkgs altogether, then the same commands use the recent version and everything works.

Should we just remove v 0.16 or is there some reason to keep it? At least it seems to me they cannot co-exist (or it requires some fixing).


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.41, NixOS, 19.09.git.bc94dcf (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61341

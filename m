From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit sha256 not matching nix-prefetch-git sha256 due to missing .gitignore
Date: Sun, 22 May 2016 17:34:30 +0000
Message-ID: <15627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15627
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I build my derivation (a python script), I am told that:

```
output path ‘/nix/store/dvpappya941lvvgj4yk6mxmm9mgg1fd5-heckler-b5b29c9’ has r:sha256 hash
‘1ciq2x1v5h9ikycrx463r66v2bnlpmb970bdxgxn46jvpj9vb12n’ when
‘183mhhvl4j3fd8x1pysp0q9v17w8jznwc0nzrrb1g16q0s9lhl3w’ was expected
```

Diffing the directories from `fetchgit` and `nix-prefetch-git`:

```
diff  -r /nix/store/dvpappya941lvvgj4yk6mxmm9mgg1fd5-heckler-b5b29c9 /nix/store/y52axsi0k2nsf0bcqmnsz811wpjasjq9-heckler
Only in /nix/store/y52axsi0k2nsf0bcqmnsz811wpjasjq9-heckler: .gitignore
```

My derivation's `src` is

```
fetchgit {
    url = "git@bitbucket.org:[my private repo]";
    rev = "b5b29c96f75f8498879a719b8ad144851e2f7dfa";
    sha256 = "183mhhvl4j3fd8x1pysp0q9v17w8jznwc0nzrrb1g16q0s9lhl3w";
};
```

Full output of `nix-build`: http://lpaste.net/1532779428856201216
Full output of `nix-prefetch-git`: http://lpaste.net/7543578849573863424
### Steps to reproduce

(I assume):
1. Run `nix-prefetch-git` on a repo with a `.gitignore`
2. Create a derivation using `fetchgit` parameters based on the output of (1.)
3. Attempt to build derivation

I can't make the repo public; let me know how I can otherwise help diagnose.
## Technical details
- System: OS X 10.10 (Yosemite)
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre83068.300e495"`
- Git version: `git version 2.8.1` from homebrew is on my path, though `git version 1.9.3 (Apple Git-50)` is the system version.
- Git repo is hosted on BitBucket

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15627

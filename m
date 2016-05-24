From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?output_path_=E2=80=98/nix/store/xyz...=E2=80=99_has_r:sha256_ha?= =?utf-8?q?sh_X_when_Y_was_expected?=
Date: Tue, 24 May 2016 17:20:35 +0000
Message-ID: <15675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15675
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
output path ‘/nix/store/yssgbm6zf3gzngpc7fidz7w3ckzzr3fb-linear-8da21dc’ has r:sha256 hash ‘0f4r7ww8aygxv0mqdsn9d7fjvrvr66f04v004kh2v5d01dp8d7f9’ when ‘08l0z6zrlbals2bwc2abbh31j9gf90vgp8sy3dcrp0knc98bgaa1’ was expected
```
### Steps to reproduce
```
 nix-build -A haskell.packages.ghc801.linear
```
## Technical details
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) `"16.09.git.429463d"`

cc @peti

I'm not sure how could this happen -- any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15675

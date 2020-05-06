From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pantheon.elementary-icon-theme: Fix build with Inkscape 1.0
Date: Wed, 06 May 2020 20:20:58 +0000
Message-ID: <87136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87136
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use rsvg-convert to fix the Inkscape 1.0 incompatibility.

Cherry-picked from upstream PR: https://github.com/elementary/icons/pull/888

Partial fix for https://github.com/NixOS/nixpkgs/issues/86930

Tested using the following fish invocations (there are minor rendering differences):

```fish
# Copy the data to working directories
set a /nix/store/2jgy87bnqw01l4jh94zx5g62xvd9zlnl-elementary-icon-theme-5.2.0
set b /nix/store/d37faf7xv98p21q7ahcgagiljqchp13k-elementary-icon-theme-5.2.0
set d share/icons/elementary/cursors
mkdir /tmp/{a,b}cur
cp $a/$d/* /tmp/acur
cp $b/$d/* /tmp/bcur

# Xcursor cannot be viewed directly, it seems
# Taken from https://unix.stackexchange.com/questions/241364/convert-xcursor-to-png
cd /tmp/acur
find . ! -name '*.*' -type f -exec xcur2png {} \;
cd /tmp/bcur
find . ! -name '*.*' -type f -exec xcur2png {} \;

# Compare
set a /tmp/acur
set b /tmp/bcur
mkdir /tmp/diffcur
set d .
for f in (cd $a/$d; fd png)
    echo Comparing $f
    compare -compose src $a/$d/$f $b/$d/$f /tmp/diffcur/$f
    # display /tmp/diffcur/$f
end
```

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87136
base-commit: f82e836e1da9f034d79eb9e73a58181c0ae070e9

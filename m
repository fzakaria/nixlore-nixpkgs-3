From: "CapSel" <CapSel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: booting nixos 17.03 image on i686 laptop MSI wind u100 causes segmentation fault in activate
Date: Sat, 25 Feb 2017 16:26:22 +0000
Message-ID: <23177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23177
X-GitHub-Login: CapSel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was having trouble updateing nixos unstable yesterday. I didn't understand what is happening and why so I started to search for proof that problem was not due to my configuration. So I did.

Right after "setting up /etc..." I see (could not copy from my laptop so re-typing it):
perl [320] segfault at 8319000 ip b73cd8c9 sp bfe647b8 error 4 in libc-2.25.so[b728c000+1b1000]

/nix/store/some_hash-nixos-system-nixos-17.03pre101839.53a2baa/activate: line 38:   320 Segmentation fault

I don't want to retype everything so script was hash-setup-etc.pl and comment:
"my" variable $xs_version can't be in package at SomePath/Cwd.pm line 7, near "my $xs_version "
BEGIN not safe after errors--compilation aborted SomePath/Cwd.pm line 47

Then about File?path.pm line 6 (twice)

and than update-users-groups.pl line 2 (twice)

chown: invalid user: 'root.root'
chown: invalid user: 'root.messagebus'
chown: invalid user: 'root.root' (many times)

unpacking the NixOS/Nixpkgs sources...
error: boost::bad_format_string: format-string is ill-formed
starting systemd...

[!!!!!!] Failed to load rescue target, freezing.
systemd freezing execution.

### Steps to reproduce
1. Go to: https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.03pre101839.53a2baa
2. Verify that is says:
Released on 2017-02-24 16:29:32 from Git commit 53a2baabbeb29ce0180b0353deb623139f1808bd via Hydra evaluation 1335618.
3. Download https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.03pre101839.53a2baa/nixos-minimal-17.03pre101839.53a2baa-i686-linux.iso
4. use dd to write to flash drive (pendrive)
5. boot i686 laptop

## Technical details
Copied from site so it does not disappear after an update:

```
nixos-unstable release nixos-17.03pre101839.53a2baa

Released on 2017-02-24 16:29:32 from Git commit 53a2baabbeb29ce0180b0353deb623139f1808bd via Hydra evaluation 1335618.

File name	Size	SHA-512 hash
binary-cache-url	23	eb8d2a51d85521c07092ed8126df19bb6f9d7c16a5275395a0e110868a4ac6c0
git-revision	40	ccfa3a51dc083c06ae1ce0634dec028e3a5ee84b68bc8c2eb5dd9f0ab8f25432
nixexprs.tar.xz	9228936	0feafcf94a133ae6a0c1b90af7885b9164a6f7435cfda99e2eb8890ea62b5d48
nixos-17.03pre101839.53a2baa-x86_64-linux.ova	1030994944	f90146c71f17f1b742ed26a6fd4578dfa49da81f671b147cd63cff3555653e54
nixos-graphical-17.03pre101839.53a2baa-x86_64-linux.iso	836763648	126d1e6cfac2cea5607ad39fefd854ba00658a05e1b13143e6c2d85d3e23e96d
nixos-minimal-17.03pre101839.53a2baa-i686-linux.iso	328204288	044a3fb46825cbab98a369dfe074f9374f26b9fd937c1b8190935b74a9b6517f
nixos-minimal-17.03pre101839.53a2baa-x86_64-linux.iso	330301440	3497fd78503161b03d8beec7ad8485de8a20932018c5a497d2eb4b19712ba0ba
src-url	36	72c0651a6f5b08949a37033594f57830b1450415f42fc71c97e89ec4bbba459f
store-paths.xz	717304	c8fbd01454fe883adf4ab188771d51536d337fa6fa2ef36ff297955f7cca7684
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23177

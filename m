From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build --run-env with --add-root not working as expected
Date: Tue, 08 Jan 2013 23:20:14 +0000
Message-ID: <250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Nix 1.3

`~/Projects/MyEnv $ nix-build --run-env '<nixpkgs>' -A irssi`

works fine but when I try it with add-root I get surprising results:

`~/Projects/MyEnv $ nix-build --run-env '<nixpkgs>' -A irssi --add-root  myroot
error: creating a garbage collector root (/nix/store/27irakzga2m3wiv7977hafjr8kaa3plb-stdenv.drv) in the Nix store is forbidden (are you running nix-build inside the store?)
/run/current-system/sw/bin/nix-build: failed to build all dependencies`

with  --indirect
```
~/Projects/MyEnv $  nix-build --run-env '<nixpkgs>' -A irssi --add-root  myroot --indirect  
error: path `/home/goibhniu/Projects/MyEnv/--indirect' is not a valid garbage collector root; it's not in the directory `/nix/var/nix/gcroots'
/run/current-system/sw/bin/nix-build: failed to build all dependencies
```
By accident I ran:
```
~/Projects/MyEnv $  nix-build --run-env '<nixpkgs>' -A irssi --indirect --add-root  ./myroot --indirect
```
which did something interesting:
```
~/Projects/MyEnv $ ls -l                                                 
total 4
lrwxrwxrwx 1 goibhniu users 50 Jan  8 23:12 --indirect -> /nix/store/b48470bj4b8d4x6z5rr62924n30cwsiq-stdenv
lrwxrwxrwx 1 goibhniu users 55 Jan  8 23:12 --indirect-2 -> /nix/store/ahg5mlj2mlp7yfl3x875pq95ar763vgj-ncurses-5.9
lrwxrwxrwx 1 goibhniu users 56 Jan  8 23:12 --indirect-3 -> /nix/store/043zrsanirjh8nbc5vqpjn93hhrf107f-bash-4.2-p24
lrwxrwxrwx 1 goibhniu users 58 Jan  8 23:12 --indirect-4 -> /nix/store/h0q955qx57zck3b73mg6f4x3951qhs5p-openssl-1.0.0i
lrwxrwxrwx 1 goibhniu users 55 Jan  8 23:12 --indirect-5 -> /nix/store/v4m3gahx1iz53v51rdinh0lcmipn1p4j-perl-5.14.2
lrwxrwxrwx 1 goibhniu users 64 Jan  8 23:12 --indirect-6 -> /nix/store/xy74fdawwpyfzag4m8sgm63x2k9lkagk-irssi-0.8.15.tar.bz2
lrwxrwxrwx 1 goibhniu users 59 Jan  8 23:12 --indirect-7 -> /nix/store/w6bwp1sq5w24n3vnmx0yifiqdq696fyf-pkg-config-0.23
lrwxrwxrwx 1 goibhniu users 55 Jan  8 23:12 --indirect-8 -> /nix/store/jsjfzx23rz1vz03wh3x23ryr54c08nb1-glib-2.34.0
```
Perhaps I'm just using it wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250

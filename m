From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unzip: appears broken on unstable
Date: Sun, 25 Oct 2015 07:11:26 +0000
Message-ID: <10585.c150898128@nixpkgs.nixlore.dev>
In-Reply-To: <10585@nixpkgs.nixlore.dev>
References: <10585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10585#issuecomment-150898128
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's indeed `x86_64-linux`, but on VirtualBox if that might matter.
Different hash is returned:
```
$ nix-hash /nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0
4454510f77eb15eae19ecec690056267
```
On another machine I do get the hash you shown.

I ran `nix-build  '<nixpkgs>' -A pkgs.unzip --check` hoping it would `fix` the build if mine is indeed broken. The tail of the log is given below. The hash is still the same as before though.
```
make[1]: Leaving directory '/tmp/nix-build-unzip-6.0.drv-0/unzip60'
installing
install flags: install SHELL=/nix/store/xag5ayq906w9zhlxs8wayv4kvpiyqphq-bash-4.3-p42/bin/bash   prefix=$(out)
mkdir -p /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin
cp unzip funzip unzipsfx /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin
cp unix/zipgrep /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin
rm -f /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipinfo
ln /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/unzip /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipinfo
mkdir -p /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1
cp man/funzip.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/funzip.1
cp man/unzip.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/unzip.1
cp man/unzipsfx.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/unzipsfx.1
cp man/zipgrep.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/zipgrep.1
cp man/zipinfo.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/zipinfo.1
chmod 755 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/funzip /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/unzip /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/unzipsfx /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipgrep /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipinfo
chmod 644 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/funzip.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/unzip.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/unzipsfx.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/zipgrep.1 /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man/man1/zipinfo.1
post-installation fixup
moving /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/man to /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/share/man
patching ELF executables and libraries in /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0
/nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipgrep
not an ELF executable
/nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipinfo
/nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/unzip
/nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/unzipsfx
/nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/funzip
gzipping man pages in /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0
stripping (with flags -S) in /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin
strip:/nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipgrep: File format not recognized
patching script interpreter paths in /nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0
/nix/store/0gz3sjwll5fa27cj11pa3r2p70330x5p-unzip-6.0/bin/zipgrep: interpreter directive changed from "/bin/sh" to "/nix/store/xag5ayq906w9zhlxs8wayv4kvpiyqphq-bash-4.3-p42/bin/sh  "
warning: rewriting hashes in ‘/nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0’; cross fingers
/nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0
```
Edit:

also,
```
nix-store --verify-path /nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0
path ‘/nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0’ was modified! expected hash ‘4a3284cbe2a6e26cfde9da57f65bb2e1666d40860b239b0365a57d6a90e170f2’, got ‘cfb677a156eb3d709382cbbaa4738c47d91ed119728d99f43c8b4c7ed5b995c8’
```
Edit 2:

ahh,, --repair did the trick:
```
nix-build '<nixpkgs>' -A pkgs.unzip --check --repair
nix-hash /nix/store/n1wvncb0g4054fb3sxd3bnaamxjhblym-unzip-6.0
ab481347dd53e6edc13f795cb987ac87
```

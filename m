From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pinentry asks for password everytime
Date: Tue, 19 Apr 2016 05:06:46 +0000
Message-ID: <14813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14813
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use pass/qtpass to manage my passwords. Upon recently - I think before I switched to 16.03 - qtpass only asked to supply the password again if the cache as set in the gpg-agent.conf has been exceeded.

Now, on 16.03, it asks for the gpg password for every entry I want to check in qtpass.

gpg-agent.conf

```
#pinentry-program /usr/bin/pinentry-qt5
pinentry-program /run/current-system/sw/bin/pinentry
keep-display
display :0.0
no-grab
# GPGConf disabled this option here at Wed 01 Dec 2010 03:33:26 PM CET
# default-cache-ttl 1800

###+++--- GPGConf ---+++###
default-cache-ttl-ssh 34560000
default-cache-ttl 86400
max-cache-ttl 864000
###+++--- GPGConf ---+++### Thu Jul 23 15:44:54 2015 CEST
# GPGConf edited this configuration file.
# It will disable options before this marked block, but it will
# never change anything below these lines.
max-cache-ttl 60480000
default-cache-ttl 60480000
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

```
16.03.581.e409886 (Emu)
```
- Nix version: (run `nix-env --version`)

```
nix-env (Nix) 1.11.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14813

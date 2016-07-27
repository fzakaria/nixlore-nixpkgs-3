From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vagrant error when adding images since 1.8.4
Date: Wed, 27 Jul 2016 14:33:38 +0000
Message-ID: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since the last 1.8.4 version of Vagrant I can not download or import images anymore (the previous 1.8.1 version is fine), every time I get the following error:

```
The box failed to unpackage properly. Please verify that the box
file you're trying to add is not corrupted and try again. The
output from attempting to unpackage (if any):

/nix/store/g4z762r2qzrwp1dmjjlks67mwx6mgg2p-vagrant-1.8.4/opt/vagrant/embedded/bin/bsdtar: symbol lookup error: /nix/store/g4z762r2qzrwp1dmjjlks67mwx6mgg2p-vagrant-1.8.4/opt/vagrant/embedded/bin/bsdtar: undefined symbol: archive_read_set_passphrase_callback
```

But when I rollback to vagrant 1.8.1 everything is fine.
### Steps to reproduce
1. Install vagrant 1.8.4
2. Try to download a image not in your cache: `vagrant box add ubuntu/xenial64`
## Technical details
- System: NixOS 16.09pre87431.3badad8 (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre87431.3badad8"

_Allowing myself to poke the maintainers and the person that did the last pull request: @lovek323, @globin, @jgeerds, and @siddharthist_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17300

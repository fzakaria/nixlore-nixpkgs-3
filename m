From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enchant fails to find aspellWithDicts dictionaries
Date: Fri, 15 Sep 2017 16:40:01 +0000
Message-ID: <29429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29429
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Enchant cannot find any aspell dictionaries when aspellWithDicts was used to install aspell. The `aspell` command on its own works fine.

### Steps to reproduce

* Put the following into your `systemPackages`:
  ~~~
  enchant
  (aspellWithDicts (ps : with ps; [ cs de en fr it ]))
  ~~~
* `echo "Hello World" > test.txt`
* `aspell -c test.txt` succeeds, i.e. does not output any errors
* `enchant test.txt` outputs: "Couldn't create a dictionary for en_US.UTF-8"; however, I expected it to succeed just like aspell

## Technical details

* System: NixOS: 17.09beta581.71fb65709c (Hummingbird)
* Nix version: 1.11.14
* Nixpkgs version: 17.09beta581.71fb65709c
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29429

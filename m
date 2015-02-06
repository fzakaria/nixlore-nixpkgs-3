From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinc module fails if private key missing
Date: Fri, 06 Feb 2015 06:33:31 +0000
Message-ID: <6195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6195
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington (Thanks for making a tinc module!)

The tinc module won't start, and gives the following error message:

`Feb 05 22:13:49 angel-nixos tinc.falsifian-pre-start[1513]: /nix/store/44hna616h8c70lr6mcqlyjjynrvkyp5a-unit-script/bin/tinc.falsifian-pre-start: line 5: tinc: command not found`

I am pretty sure the trouble is this line in /nixos/modules/services/networking/tinc.nix:

```
[ -f "/etc/tinc/${network}/ed25519_key.priv" ] || tinc -n ${network} generate-ed25519-keys
```

This should call `${data.package}/bin/tinc` or something like that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6195

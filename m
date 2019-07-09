From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-jsonrpc-server bad checksum in 19.03
Date: Tue, 09 Jul 2019 11:51:45 +0000
Message-ID: <64485.c509611011@nixpkgs.nixlore.dev>
In-Reply-To: <64485@nixpkgs.nixlore.dev>
References: <64485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64485#issuecomment-509611011
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They did an oopsie:
```diff
$ diff -r /nix/store/fsfhi13vi6q3q53qa3vg96njscfagjci-source /nix/store/a2zxg3zpr8g9c25l4z380yfq4fmgcjhr-0.0.2.tar.gz
diff -r /nix/store/fsfhi13vi6q3q53qa3vg96njscfagjci-source/jsonrpc/_version.py /nix/store/a2zxg3zpr8g9c25l4z380yfq4fmgcjhr-0.0.2.tar.gz/jsonrpc/_version.py
26c26
<     git_refnames = " (HEAD -> develop, tag: 0.0.2)"
---
>     git_refnames = " (tag: 0.0.2)"
```

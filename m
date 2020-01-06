From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Mon, 06 Jan 2020 15:45:24 +0000
Message-ID: <76825.c571189670@nixpkgs.nixlore.dev>
In-Reply-To: <76825@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#issuecomment-571189670
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to v0.1.4 which also fixes non-Linux support.

```
[matt@routnerr-2:~/src/nixpkgs]$ nix-build -A corerad
these derivations will be built:                                                         
  /nix/store/if9kbsrcbma7473yq49lv4dwr01q74dl-remove-references-to.drv
  /nix/store/zrlxld4wn7izmjwrnvjvb6hi4yc0rfdf-corerad-0.1.4.drv 
[...]
[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad -init

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad
2020/01/06 10:43:55 CoreRAD v0.1.4 (ALPHA) starting with configuration file "corerad.toml"
2020/01/06 10:43:55 failed to run: failed to look up interface "eth0": route ip+net: no such network interface

```

Ready for another review when you are @jonringer! Thank you.

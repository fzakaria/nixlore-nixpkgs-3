From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 14 Mar 2021 19:14:23 +0000
Message-ID: <85039.c798962759@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-798962759
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without the testing module shown above

`ras-mc-ctl --summary` yields `ras-mc-ctl: drivers are loaded.`

`lsmod | grep "edac"` yields
```
amd64_edac_mod         32768  0
edac_mce_amd           32768  1 amd64_edac_mod
edac_core              57344  2 amd64_edac_mod
```

From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --help doesn't work
Date: Mon, 01 Oct 2018 09:56:07 +0000
Message-ID: <43487.c425851882@nixpkgs.nixlore.dev>
In-Reply-To: <43487@nixpkgs.nixlore.dev>
References: <43487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43487#issuecomment-425851882
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running firejail as root once, the error changes to
```$ firejail
Error: cannot create /run/firejail/profile/26961
```
The `suid` bit is missing on `/run/current-system/sw/bin/firejail` and `/nix/store/.....firejail-0.9.54/bin/firejail`.

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbsm build is slightly impure
Date: Sun, 09 Sep 2018 15:31:51 +0000
Message-ID: <46429.c419723843@nixpkgs.nixlore.dev>
In-Reply-To: <46429@nixpkgs.nixlore.dev>
References: <46429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46429#issuecomment-419723843
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, feeding the `openbsm` build `bootstrap_cmds` as `buildInput` "fixes" it (so I can continue testing), but it should still be grabbing the .defs file from Libsystem rather than an impure path.

From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Tue, 23 Feb 2021 17:17:09 +0000
Message-ID: <77383.c784362810@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-784362810
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed down my error further. The lool user cannot connect to the nix daemon to use `nix-store`. I was able to get the same error like this:
```
sudo -u lool bash
nix-store --query --requisites /nix/store/8bcc24znygvjgxxhn1hxlag753w112ck-libreoffice-7.0.4.2/
```
which outputs:
```
error: --- Error ----------------------------------------------------- nix-store
cannot open connection to remote store 'daemon': error: --- SysError -------------------------------------------------- nix-store
reading from file: Connection reset by peer
```

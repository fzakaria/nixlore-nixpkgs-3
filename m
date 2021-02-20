From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Sat, 20 Feb 2021 23:59:37 +0000
Message-ID: <77383.c782767903@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-782767903
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying out this PR with the default settings. I imported the module and added libreoffice-online to pkgs with an overlay. Everything built alright, but I ran into an error with the systemd service:
```
Matching LibreOffice version not found, reinitializing systemplate, this may take a while ...
error: cannot open connection to remote store 'daemon': reading from file: Connection reset by peer
cp: missing destination file operand after '/var/lib/lool/systemplate/nix/store'
Try 'cp --help' for more information.
mv: cannot stat '/var/lib/lool/systemplate/nix/store/8bcc24znygvjgxxhn1hxlag753w112ck-libreoffice': No such file or directory
```
The error seems to be happening with the `nix-store` command in the systemplate setup script. But interestingly the script runs without error if I run it manually. So I think the nix daemon is unreachable by the script when run as a systemd service for some reason. I should also note that I am on nixUnstable.

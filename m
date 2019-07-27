From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Sat, 27 Jul 2019 09:53:55 +0000
Message-ID: <64985.c515671756@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-515671756
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git clone https://github.com/symphorien/nixpkgs
git checkout utsushi
```
Add this to `/etc/nixos/configuration.nix`:
```nix
 {
        hardware.sane.extraBackends = [ pkgs.utsushi ];
        services.udev.packages = [ pkgs.utsushi ];
}
```
And then rebuild:
```
sudo nixos-rebuild -I nixpkgs=/path/to/nixpkgs/clone switch
```
You must logout and login again for changes to have effect (sane relies on LD_LIBRARY_PATH).

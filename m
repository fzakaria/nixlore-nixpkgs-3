From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Albert help request]: open file with nautilus instead of chrome
Date: Wed, 10 Jan 2018 06:51:48 +0000
Message-ID: <25556.c356515646@nixpkgs.nixlore.dev>
In-Reply-To: <25556@nixpkgs.nixlore.dev>
References: <25556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25556#issuecomment-356515646
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xdg-open` is using `xdg-mime` to get the filetype associated to a file or directory. They might be something missing in nixos concerning `xdg-mime`:

```
λ ~ → xdg-mime query filetype /home/vagrant

λ ~ → xdg-mime query filetype /home/vagrant/.zshrc 

λ ~ → XDG_CURRENT_DESKTOP='X-Generic' xdg-mime query filetype /home/vagrant
inode/directory

λ ~ → XDG_CURRENT_DESKTOP='X-Generic' xdg-mime query filetype /home/vagrant/.zshrc 
text/plain
```

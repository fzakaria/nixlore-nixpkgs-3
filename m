From: "takedawilliam" <takedawilliam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Sun, 09 Aug 2020 20:31:32 +0000
Message-ID: <61539.c671097572@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-671097572
X-GitHub-Login: takedawilliam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skvl: to develop further from @worldofpeace's comment, you can use the following commands to auto start secrets & pkcs11 components
```
mkdir ~/.config/autostart
cd $(dirname $(readlink -e $(which gnome-keyring)))
cp ../etc/xdg/autostart/*.desktop ~/.config/autostart
sed -i '/^OnlyShowIn.*$/d' ~/.config/autostart/gnome-keyring*.desktop
```
@worldofpeace I didn't notice line 170. I just blindly copy-paste the line that seems working. Thanks for pointing out.

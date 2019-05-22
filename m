From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty networking.nameservers wipes /etc/resolv.conf after a rebuild
Date: Wed, 22 May 2019 14:40:30 +0000
Message-ID: <61490.c494832451@nixpkgs.nixlore.dev>
In-Reply-To: <61490@nixpkgs.nixlore.dev>
References: <61490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61490#issuecomment-494832451
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this problem. It seems to be because NetworkManager's default setting for rc-manager has changed from "resolvconf" to "symlink" - at least the behavior indicates this, even if the documentation states that "symlink" is and was the default setting.

I've fixed it in my config by setting
 ```
networking.networkmanager.extraConfig = ''
  [main]
  rc-manager=resolvconf
'';
```

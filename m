From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-gtk: fix usb redirection
Date: Thu, 15 Mar 2018 14:58:28 +0000
Message-ID: <35214.c373405527@nixpkgs.nixlore.dev>
In-Reply-To: <35214@nixpkgs.nixlore.dev>
References: <35214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35214#issuecomment-373405527
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would actually suggest to resolve this not via suid wapper, but with an option to generate an appropriate group for usb devices and authorize users to access them. suid seems a little bit of an overkill, just for USB access?

My configuration:
```nix
  # add new group for usb
  users.groups = { usb = {}; };

 # let all usb devices be in the usb group
  services.udev.extraRules = ''
    KERNEL=="*", SUBSYSTEMS=="usb", MODE="0664", GROUP="usb"
  ''; 
```

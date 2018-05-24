From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Installing VirtualBox on NixOS
Date: Thu, 24 May 2018 00:02:58 +0000
Message-ID: <13267.c391541627@nixpkgs.nixlore.dev>
In-Reply-To: <13267@nixpkgs.nixlore.dev>
References: <13267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13267#issuecomment-391541627
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't it be simply
```nix
virtualisation.virtualbox.host.enable = true;
users.extraUsers.myuser.extraGroups = ["vboxusers"];
```

as described in the [options](https://nixos.org/nixos/options.html#virtualbox.host.enable)?

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox image is missing nixos nix-channel
Date: Thu, 03 Jan 2019 21:45:11 +0000
Message-ID: <53296.c451287383@nixpkgs.nixlore.dev>
In-Reply-To: <53296@nixpkgs.nixlore.dev>
References: <53296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53296#issuecomment-451287383
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should have root channels installed. You have to use sudo -i with nix-channel unfortunately:

```
sudo -i nix-channel --list
```

(That issue was fixed in https://github.com/NixOS/nix/pull/2400 & will hopefully be available for 19.03)

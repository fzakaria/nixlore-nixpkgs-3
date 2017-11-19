From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Sun, 19 Nov 2017 23:42:00 +0000
Message-ID: <31826.c345560279@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-345560279
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine, you can do this to activate the user service for all users:

```nix
systemd.user.services.syncthing.wantedBy = [ "default.target" ];
```

From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Tue, 10 Jul 2018 01:54:24 +0000
Message-ID: <31826.c403674010@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-403674010
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this follow the [emacs per-user service example in the manual](https://nixos.org/nixos/manual/#idm140737315994096)?

In other words:

```nix
{ 
  services.syncthing.enable = false; # Do not start the service system-wide...
  services.syncthing.install = true; # ...but never-the-less, make it available to individual users
}
```

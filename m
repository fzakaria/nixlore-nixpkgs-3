From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:37:43 +0000
Message-ID: <20905.rc90788308@nixpkgs.nixlore.dev>
In-Reply-To: <20905.patch.7a2724a7da14@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.patch.7a2724a7da14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788308
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -629,4 +629,5 @@
>    ./virtualisation/vmware-guest.nix
>    ./virtualisation/xen-dom0.nix
>    ./virtualisation/xe-guest-utilities.nix
> +  ./virtualisation/keystone.nix

IMHO, I think keystone is not about virtualization at all.
My preference would be to either:
- move separate services to categories that match what they do
- create sub-category in virtualisation for open stack and keep everything there, i.e.
```
virtualisation.openstack = {
  keystone.enable=true;
};
```

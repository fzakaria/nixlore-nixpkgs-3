From: "Xpl0itR" <Xpl0itR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: the default virtual network cannot be removed
Date: Thu, 10 Jun 2021 05:00:21 +0000
Message-ID: <73418.c858300630@nixpkgs.nixlore.dev>
In-Reply-To: <73418@nixpkgs.nixlore.dev>
References: <73418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73418#issuecomment-858300630
X-GitHub-Login: Xpl0itR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue. Made a workaround for the meantime:
```
systemd.services.destroy-libvirtd-default-network = {
  path     = [ pkgs.libvirt ];
  requires = [ "libvirtd.service" ];
  after    = [ "libvirtd.service" ];
  wantedBy = [ "multi-user.target" ];
  script   = ''
if [[ $(virsh net-list --name) == *"default"* ]]; then
  virsh net-destroy default && virsh net-undefine default
else
  echo "libvirt default network has already been destroyed"
fi
  '';
};
```

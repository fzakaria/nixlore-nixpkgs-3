From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ceph error
Date: Thu, 12 Mar 2015 17:12:38 +0000
Message-ID: <6773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6773
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
Using `unstable-small` channel.
Have

``` nix
  fileSystems."/ceph" = { 
      device = "192.168.0.81:/";
      fsType = "ceph";
      options = "name=admin,secretfile=/root/admin.key";
    };
  environment.systemPackages = with pkgs; [ ceph ];
```

in my `configuration.nix`
But it doesn't mount. Getting 

``` systemd
● ceph.mount
   Loaded: not-found (Reason: No such file or directory)
   Active: inactive (dead)

Mar 12 08:19:07 kraken systemd[1]: Mounting /ceph...
Mar 12 08:19:07 kraken mount[52235]: sh: /sbin/modprobe: No such file or directory
Mar 12 08:19:59 kraken systemd[1]: Unmounting /ceph...
Mar 12 08:19:59 kraken systemd[1]: ceph.mount mount process exited, code=exited status=32
Mar 12 08:19:59 kraken systemd[1]: Unmounted /ceph.
Mar 12 08:19:59 kraken systemd[1]: Unit ceph.mount entered failed state.
Mar 12 08:19:59 kraken umount[52451]: umount: /ceph: not mounted
Mar 12 08:20:07 kraken mount[52235]: failed to load ceph kernel module (127)
Mar 12 08:20:07 kraken mount[52235]: mount error 5 = Input/output error
Mar 12 08:21:19 kraken systemd[1]: Unmounted /ceph.
```

Using `14.12` channel and everything works fine.
cc @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6773

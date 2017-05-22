From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt ssh_image in nix/libvirtd.nix (nixops)
Date: Mon, 22 May 2017 13:55:07 +0000
Message-ID: <25988.c303106974@nixpkgs.nixlore.dev>
In-Reply-To: <25988@nixpkgs.nixlore.dev>
References: <25988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25988#issuecomment-303106974
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



# removed /nix/var/nix/gcroots/auto links
```
[root@nixcloud0001:/nix/var/nix/gcroots/auto]# ls -lathr
total 28K
lrwxrwxrwx 1 root root  16 Aug 17  2016 0wsravmnl77xgjf1s665j7cdfazsr9ag -> /root/vms/result
lrwxrwxrwx 1 root root  29 Nov  6  2016 vkq589nskczilcd85l317s7cjgg72crm -> /tmp/nixops-tmpGpRW2B/configs
lrwxrwxrwx 1 root root  20 Dec 12 18:17 ir9nsl5pm4h0mhks5q783pmpyp1jpvl5 -> /root/nixpkgs/result
lrwxrwxrwx 1 root root  37 Mar 21 18:56 qmmvdbyfbfyz2pj6qh05ymxahnjdcrbz -> /root/tmp/nixcloud-backend/result-bin
lrwxrwxrwx 1 root root  33 Mar 28 01:25 kqy0f918pympsq2pcrv65ljv48yfhymd -> /tmp/nixos-rebuild.FYSHpj/nix.drv
lrwxrwxrwx 1 root root  29 Mar 28 01:26 hhln8dxypkpl6j3qjwa24w5amj72ngfp -> /tmp/nixos-rebuild.FYSHpj/nix
lrwxrwxrwx 1 root root  12 Apr 23 10:09 7h9kz6xpi43rhva1alqny0hi54w6203b -> /root/result
drwxr-xr-x 1 root root  84 May 21 14:48 ..
```

i removed all of the above

# nix-collect-garbage
```
nix-collect-garbage -d
removing old generations of profile /nix/var/nix/profiles/per-user/root/channels
removing old generations of profile /nix/var/nix/profiles/default
removing old generations of profile /nix/var/nix/profiles/system
removing generation 58
removing generation 59
removing generation 60
finding garbage collector roots...
removing stale link from ‘/nix/var/nix/gcroots/auto/v0cl77ahvhsgrgap1zkwj19b33nrq7ns’ to ‘/run/user/0/nix-build.DxqXuf/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/hqacip32478cza4yli6by8aba9kd0xpj’ to ‘/run/user/0/nix-build.DxqXuf/result’
removing stale link from ‘/nix/var/nix/gcroots/auto/3h0j9ki9gsphy4d0cqs6vl9xcy1a727x’ to ‘/tmp/nixos-rebuild.NkCpFH/nix.drv’
removing stale link from ‘/nix/var/nix/gcroots/auto/sv057fbx8ik4gdl86iz74f5lk2n19zf6’ to ‘/tmp/nixos-rebuild.NkCpFH/nix’
removing stale link from ‘/nix/var/nix/gcroots/auto/gnglvzaqxcnldd83d2kh3g1s5wglvxcz’ to ‘/run/user/0/nix-build.JlnChz/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/3p13i8q3swgqlqldd36pw5dmq0gn1dp5’ to ‘/run/user/0/nix-build.JlnChz/result’
removing stale link from ‘/nix/var/nix/gcroots/auto/vsm6cj2rw8k5z4v30i43il6x162vbmw0’ to ‘/run/user/0/nix-build.oKSy4D/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/m5a99zaq62zxqb5w1ys3vv408ifyri0j’ to ‘/run/user/0/nix-build.oKSy4D/result’
removing stale link from ‘/nix/var/nix/gcroots/auto/rnsfi6vhhzl02cbc56b7f8r8k08jm7ll’ to ‘/tmp/nixos-rebuild.Gva0tJ/nix.drv’
removing stale link from ‘/nix/var/nix/gcroots/auto/2kyjsjx7x60l4c2ana29d9wclk4qdh7y’ to ‘/tmp/nixos-rebuild.Gva0tJ/nix’
removing stale link from ‘/nix/var/nix/gcroots/auto/g7q4m25mjp5h8vczacgfsxwnry1b60q6’ to ‘/run/user/0/nix-build.ShPhZO/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/hvb1fiq9k1j2fr1c7qp1nil3wpanwi2m’ to ‘/run/user/0/nix-build.ShPhZO/result’
removing stale link from ‘/nix/var/nix/gcroots/auto/cy1vf354pjpryx5i3x2iv8smaj8fi6li’ to ‘/run/user/0/nix-build.GDeJWq/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/sbcz1x6vwris107gzfrlvhfrc3pljsnl’ to ‘/run/user/0/nix-build.GDeJWq/result’
removing stale link from ‘/nix/var/nix/gcroots/auto/r30sfs3rzavnyylzx8p7snz6vwv8c3v0’ to ‘/tmp/nixos-rebuild.tfRFfX/nix.drv’
removing stale link from ‘/nix/var/nix/gcroots/auto/ai22vfw83965hf8vgizlzj01p96j6bab’ to ‘/tmp/nixos-rebuild.tfRFfX/nix’
removing stale link from ‘/nix/var/nix/gcroots/auto/46q61mkrja4dnsyqw0nrm0npajd71gfp’ to ‘/run/user/0/nix-build.t6HR83/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/7jzsmjdg20bh76ydh8h4xwz6vb3ph9qz’ to ‘/run/user/0/nix-build.t6HR83/result’
deleting garbage...
deleting ‘/nix/store/9m89xgpy29sgnqp3jljxzsv9bhprkg8v-libvirtd-ssh-image’

```

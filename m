From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Wed, 04 Oct 2017 23:21:25 +0000
Message-ID: <29873.c334317139@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-334317139
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel the error keeps the same:
```
Oct 05 01:12:07 nixos NetworkManager[681]: <warn>  [1507158727.2239] vpn-connection[0x26e3300,4d128ccf-4a61-43b6-9b2b-a631d5ddd5fb,"My VPN",0]: Could not launch the VPN service. error: Failed to execute child process "/nix/store/p9jwifzhb9433nwfrq7jibkmsrsbwydp-NetworkManager-strongswan-1.4.1/libexec/ipsec/charon-nm" (No such file or directory).
```For some reason, the `--with-charon=${strongswan}/libexec/ipsec/charon-nm` optionflag does not work. How can we check what actually is done in the `NetworkManager-strongswan` build? I think that the problem is logical solved, as we can force `strongswan` to build the `charon-nm` file. The only problem left is to make `NetworkManager-strongswan` acknowledge where it resides.

Edit:

As I can tell from the build output, the configure options are correct:
```
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/01gk57f1zdpvzswviab6mvhvhm4jyf9b-NetworkManager-strongswan-1.4.1 --with-charon=/nix/store/b1c4d1mi4qlks8lbc6b2m5g7syala17l-strongswan-5.5.3/libexec/ipsec/charon-nm 
```
So, either the configure options are not used on the `configure.sh` script, or they are not parsed correctly by that script.

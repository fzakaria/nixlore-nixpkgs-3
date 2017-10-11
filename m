From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: L2TP VPN "Cannot create run-dir " / how to restart network-manager with the latest derivations
Date: Wed, 11 Oct 2017 03:42:36 +0000
Message-ID: <30147.c335673456@nixpkgs.nixlore.dev>
In-Reply-To: <30147@nixpkgs.nixlore.dev>
References: <30147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30147#issuecomment-335673456
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot; I patched accordingly and it solved the dbus problem.

After solving that I got:
`VPN connection: failed to connect: 'Could not write /etc/ipsec.d/nm-l2tp-ipsec-74615f38-bdb3-424b-898c-440e3f490289.sec`
My first reflex was to create /etc/ipsec.d manually. Afterwards it seemed to run but could not connect.
```
oct. 11 12:25:57 jedha NetworkManager[9391]: Stopping strongSwan IPsec failed: starter is not running
oct. 11 12:25:59 jedha NetworkManager[9391]: Starting strongSwan 5.6.0 IPsec [starter]...
oct. 11 12:25:59 jedha NetworkManager[9391]: Loading config setup
oct. 11 12:25:59 jedha NetworkManager[9391]: Loading conn '74615f38-bdb3-424b-898c-440e3f490289'
oct. 11 12:25:59 jedha ipsec_starter[31169]: Starting strongSwan 5.6.0 IPsec [starter]...
oct. 11 12:25:59 jedha ipsec_starter[31169]: Loading config setup
oct. 11 12:25:59 jedha ipsec_starter[31169]: Loading conn '74615f38-bdb3-424b-898c-440e3f490289'
oct. 11 12:25:59 jedha NetworkManager[9391]: sh: modprobe : commande introuvable
oct. 11 12:25:59 jedha NetworkManager[9391]: sh: modprobe : commande introuvable
oct. 11 12:25:59 jedha NetworkManager[9391]: sh: modprobe : commande introuvable
oct. 11 12:25:59 jedha NetworkManager[9391]: sh: modprobe : commande introuvable
oct. 11 12:25:59 jedha NetworkManager[9391]: sh: modprobe : commande introuvable
oct. 11 12:25:59 jedha NetworkManager[9391]: found netkey IPsec stack
oct. 11 12:25:59 jedha ipsec_starter[31169]: found netkey IPsec stack
oct. 11 12:25:59 jedha ipsec_starter[31183]: Attempting to start charon...
oct. 11 12:25:59 jedha charon[31184]: 00[DMN] Starting IKE charon daemon (strongSwan 5.6.0, Linux 4.13.4, x86_64)
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] PKCS11 module '<name>' lacks library path
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] dnscert plugin is disabled
oct. 11 12:25:59 jedha charon[31184]: 00[NET] using forecast interface eno1
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] joining forecast multicast groups: 224.0.0.1,224.0.0.22,224.0.0.251,224.0.0.252,239.255.255.250
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] loading ca certificates from '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.d/cacerts'
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] loading aa certificates from '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.d/aacerts'
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] loading ocsp signer certificates from '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.d/ocspcerts'
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] loading attribute certificates from '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.d/acerts'
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] loading crls from '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.d/crls'
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] loading secrets from '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.secrets'
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] opening triplet file /nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.d/triplets.dat failed: No such file or directory
oct. 11 12:25:59 jedha charon[31184]: 00[CFG] no script for ext-auth script defined, disabled
oct. 11 12:25:59 jedha charon[31184]: 00[LIB] loaded plugins: charon unbound pkcs11 aesni aes des rc2 sha2 sha1 md5 rdrand random nonce x509 revocation constraints acert pubkey pkcs1 pkcs7 pkcs8 pkcs12 pgp dnskey sshkey dnscert pem af-alg fips-prf gmp curve25519 chapoly xcb
oct. 11 12:25:59 jedha charon[31184]: 00[JOB] spawning 16 worker threads
oct. 11 12:25:59 jedha ipsec_starter[31183]: charon (31184) started after 220 ms
oct. 11 12:25:59 jedha charon[31184]: 05[CFG] received stroke: add connection '74615f38-bdb3-424b-898c-440e3f490289'
oct. 11 12:25:59 jedha charon[31184]: 05[CFG] added configuration '74615f38-bdb3-424b-898c-440e3f490289'
oct. 11 12:26:00 jedha charon[31184]: 06[CFG] rereading secrets
oct. 11 12:26:00 jedha charon[31184]: 06[CFG] loading secrets from '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/ipsec.secrets'
oct. 11 12:26:00 jedha charon[31184]: 07[CFG] received stroke: initiate '74615f38-bdb3-424b-898c-440e3f490289'
oct. 11 12:26:00 jedha charon[31184]: 16[IKE] initiating Main Mode IKE_SA 74615f38-bdb3-424b-898c-440e3f490289[1] to FAKEIP
oct. 11 12:26:00 jedha charon[31184]: 16[IKE] initiating Main Mode IKE_SA 74615f38-bdb3-424b-898c-440e3f490289[1] to FAKEIP
oct. 11 12:26:00 jedha charon[31184]: 16[ENC] generating ID_PROT request 0 [ SA V V V V V ]
oct. 11 12:26:00 jedha charon[31184]: 16[NET] sending packet: from 192.168.0.129[500] to FAKEIP[500] (240 bytes)
oct. 11 12:26:04 jedha charon[31184]: 11[IKE] sending retransmit 1 of request message ID 0, seq 1
oct. 11 12:26:04 jedha charon[31184]: 11[NET] sending packet: from 192.168.0.129[500] to FAKEIP[500] (240 bytes)
oct. 11 12:26:10 jedha NetworkManager[9391]: Stopping strongSwan IPsec...
oct. 11 12:26:10 jedha charon[31184]: 00[DMN] signal of type SIGINT received. Shutting down
oct. 11 12:26:10 jedha charon[31184]: 00[IKE] destroying IKE_SA in state CONNECTING without notification
oct. 11 12:26:10 jedha NetworkManager[9391]: initiating Main Mode IKE_SA 74615f38-bdb3-424b-898c-440e3f490289[1] to FAKEIP
oct. 11 12:26:10 jedha NetworkManager[9391]: generating ID_PROT request 0 [ SA V V V V V ]
oct. 11 12:26:10 jedha NetworkManager[9391]: sending packet: from 192.168.0.129[500] to FAKEIP[500] (240 bytes)
oct. 11 12:26:10 jedha NetworkManager[9391]: sending retransmit 1 of request message ID 0, seq 1
oct. 11 12:26:10 jedha NetworkManager[9391]: sending packet: from 192.168.0.129[500] to FAKEIP[500] (240 bytes)
oct. 11 12:26:10 jedha NetworkManager[9391]: destroying IKE_SA in state CONNECTING without notification
oct. 11 12:26:10 jedha NetworkManager[9391]: establishing connection '74615f38-bdb3-424b-898c-440e3f490289' failed
oct. 11 12:26:10 jedha ipsec_starter[31183]: child 31184 (charon) has quit (exit code 0)
oct. 11 12:26:10 jedha ipsec_starter[31183]: 
oct. 11 12:26:10 jedha nm-l2tp-service[31153]: g_dbus_method_invocation_take_error: assertion 'error != NULL' failed
oct. 11 12:26:10 jedha NetworkManager[9391]: <warn>  [1507692370.5294] vpn-connection[0x1ba9690,74615f38-bdb3-424b-898c-440e3f490289,"Connexion VPN 1",0]: VPN connection: failed to connect: 'Message recipient disconnected from message bus without replying'

```
strongswan/networkmanager/networkmanager-l2tp should be able to access the same files as there is some read/rewrite of secrets I believe (sthg I read in the code).
So I changed the networkmanager_l2tp so that it uses ${strongswan}/etc instead of /etc/ but on install it doesn't like to touch the hierarchy of the other derivation. I wonder what should be done here.
```
ec'
libtool: install: /nix/store/z8s1fy0ac1p1dgf0p0bxlmnn4h72qsfg-coreutils-8.28/bin/install -c nm-l2tp-auth-dialog /nix/store/ys21sp0b63nihijyj730y8nlhmwp10qj-NetworkManager-l2tp-gnome-1.2.8/libexec/nm-l2tp-auth-dialog
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp/auth-dialog'
make[1]: Leaving directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp/auth-dialog'
make[1]: Entering directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp'
make[2]: Entering directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/z8s1fy0ac1p1dgf0p0bxlmnn4h72qsfg-coreutils-8.28/bin/mkdir -p '/nix/store/ys21sp0b63nihijyj730y8nlhmwp10qj-NetworkManager-l2tp-gnome-1.2.8/share/appdata'
 /nix/store/z8s1fy0ac1p1dgf0p0bxlmnn4h72qsfg-coreutils-8.28/bin/install -c -m 644 appdata/network-manager-l2tp.metainfo.xml '/nix/store/ys21sp0b63nihijyj730y8nlhmwp10qj-NetworkManager-l2tp-gnome-1.2.8/share/appdata'
 /nix/store/z8s1fy0ac1p1dgf0p0bxlmnn4h72qsfg-coreutils-8.28/bin/mkdir -p '/nix/store/ys21sp0b63nihijyj730y8nlhmwp10qj-NetworkManager-l2tp-gnome-1.2.8/etc/dbus-1/system.d'
 /nix/store/z8s1fy0ac1p1dgf0p0bxlmnn4h72qsfg-coreutils-8.28/bin/install -c -m 644 nm-l2tp-service.conf '/nix/store/ys21sp0b63nihijyj730y8nlhmwp10qj-NetworkManager-l2tp-gnome-1.2.8/etc/dbus-1/system.d'
 /nix/store/z8s1fy0ac1p1dgf0p0bxlmnn4h72qsfg-coreutils-8.28/bin/mkdir -p '/nix/store/ys21sp0b63nihijyj730y8nlhmwp10qj-NetworkManager-l2tp-gnome-1.2.8/lib/NetworkManager/VPN'
 /nix/store/z8s1fy0ac1p1dgf0p0bxlmnn4h72qsfg-coreutils-8.28/bin/install -c -m 644 nm-l2tp-service.name '/nix/store/ys21sp0b63nihijyj730y8nlhmwp10qj-NetworkManager-l2tp-gnome-1.2.8/lib/NetworkManager/VPN'
make  install-data-hook
make[3]: Entering directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp'
mkdir -p /nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/NetworkManager/VPN
mkdir: cannot create directory '/nix/store/4b15381yxcychsiaip2cwrr923k03x07-strongswan-5.6.0/etc/NetworkManager': Permission denied
make[3]: *** [Makefile:999: install-data-hook] Error 1
make[3]: Leaving directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp'
make[2]: *** [Makefile:921: install-data-am] Error 2
make[2]: Leaving directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp'
make[1]: *** [Makefile:868: install-am] Error 2
make[1]: Leaving directory '/tmp/nix-build-NetworkManager-l2tp-gnome-1.2.8.drv-0/l2tp'
```

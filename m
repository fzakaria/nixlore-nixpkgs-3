From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cache.nixos.org download speed is unacceptable in China after switch to fastly
Date: Tue, 20 Aug 2019 13:53:32 +0000
Message-ID: <67082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67082
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**After cache.nixos.org switch to fastly, download speed in China is unacceptable**

**To Reproduce**
Just try to download any big package from cache.nixos.org in China(China Telecom,  Shanghai)

**Expected behavior**
Download speed of cache.nixos.org is acceptable.

**Screenshots**
A test command of "wget http://cache.nixos.org/nar/1r7qx8fvm0nnppjpc9f09mi40gr4c9djmavb3b8ss9k8gi70h5sc.nar.xz"
```
--2019-08-20 21:35:45--  http://cache.nixos.org/nar/1r7qx8fvm0nnppjpc9f09mi40gr4c9djmavb3b8ss9k8gi70h5sc.nar.xz
Resolving cache.nixos.org (cache.nixos.org)... 151.101.110.217, 2a04:4e42:1a::729
Connecting to cache.nixos.org (cache.nixos.org)|151.101.110.217|:80... connected.
HTTP request sent, awaiting response... 200 OK
Length: 29091196 (28M) [binary/octet-stream]
Saving to: ‘1r7qx8fvm0nnppjpc9f09mi40gr4c9djmavb3b8ss9k8gi70h5sc.nar.xz’

ar.xz                  29%[======>                  ]   8.24M  18.1KB/s    eta 19m 11s
```
**Additional context**
output of command "dig cache.nixos.org"
```
; <<>> DiG 9.12.3-P1 <<>> cache.nixos.org
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 43361
;; flags: qr rd ra; QUERY: 1, ANSWER: 2, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 4096
;; QUESTION SECTION:
;cache.nixos.org.		IN	A

;; ANSWER SECTION:
cache.nixos.org.	1011	IN	CNAME	dualstack.v2.shared.global.fastly.net.
dualstack.v2.shared.global.fastly.net. 261 IN A	151.101.110.217

;; Query time: 0 msec
;; SERVER: 10.59.15.254#53(10.59.15.254)
;; WHEN: Tue Aug 20 21:32:00 CST 2019
;; MSG SIZE  rcvd: 111
```
output of tracepath to cache.nixos.org (may WAN IP is replaced with "xxx.xxx.xxx.xxx")
```
 1?: [LOCALHOST]                      pmtu 1500
 1:  xps13                                                 0.027ms 
 1:  xps13                                                 0.019ms 
 2:  LEDE.local                                            2.227ms 
 3:  LEDE.local                                            2.139ms pmtu 1492
 3:  xxx.xxx.xxx.xxx                                         6.048ms 
 4:  61.152.3.77                                           9.579ms 
 5:  61.152.86.190                                         5.318ms 
 6:  202.97.50.142                                        22.084ms 
 7:  ???                                                  23.483ms 
 8:  202.97.94.10                                        144.298ms 
 9:  ae-1.r31.tokyjp05.jp.bb.gin.ntt.net                 128.724ms 
10:  ae-3.r01.tokyjp08.jp.bb.gin.ntt.net                 134.275ms 
11:  no reply
12:  no reply
13:  no reply
14:  no reply
15:  no reply
16:  no reply
17:  no reply
18:  no reply
19:  no reply
20:  no reply
21:  no reply
22:  no reply
23:  no reply
24:  no reply
25:  no reply
26:  no reply
27:  no reply
28:  no reply
29:  no reply
30:  no reply
     Too many hops: pmtu 1492
     Resume: pmtu 1492 
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172231.7b36963e7a7 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6631_e58a7144`
 - channels(root): `"nixos-19.03.172231.7b36963e7a7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67082

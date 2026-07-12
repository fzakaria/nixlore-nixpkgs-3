From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Sun, 12 Jul 2026 11:34:32 +0000
Message-ID: <27535.c4951022012@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-4951022012
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit 2:

I've made a daemon service for this. https://github.com/yueyinqiu/NixDaemonProxy

Basically it runs a small local proxy that the daemon always points at, and you switch the actual upstream (HTTP/SOCKS/direct) on the fly with a single command — no editing config, no rebuild, no restart. So switching proxies or going direct is instant, and my NixOS config stays proxy-free.

I'm not super familiar with NixOS/Linux though, so I'm not 100% sure I've done everything the "right" way — if anyone spots issues or has suggestions, please let me know.

---
---
---

Edit history
Edit:

It finally worked with：
```sh
sudo all_proxy=socks5h://127.0.0.1:52138 nixos-rebuild switch --flake ".#$(hostname)"
```
Yes! It will follow the proxy variables here! We no longer need to set a proxy for nix-daemon (and it won't work???).

Note that this is just my personal test result. I haven't found any documentation explaining this. [This section in the manual](https://nix.dev/manual/nix/2.34/installation/env-variables.html#proxy-environment-variables) might be relevent but it's part of `nix Installation`, so I don't know whether it should apply to `nixos-rebuild` (seems yes) / `nix shell` (seems to depend on whether you are `root` ???).

---
---
---

Hello. I'm very sorry to bother you, but why is it that after I set up a proxy for nix-daemon, nixos-rebuild does not actually access it?

I can see that the environment variable has been set:
```sh
$ sudo cat /proc/$(pidof nix-daemon)/environ | tr '\0' '\n' | grep proxy
https_proxy=http://localhost:52207
http_proxy=http://localhost:52207
all_proxy=http://localhost:52207
```
To know whether it's using a proxy, I deployed it with mitmproxy, and I have confirmed that the service is on (404 here is just the expected response):
```sh
Jul 12 19:15:44 earth-latitude-7490 systemd[1]: Started Proxy for nix-daemon.
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:15:46.405] Loading script /nix/store/69fm0mk5jhsikpzgp>
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:15:46.406] HTTP(S) proxy listening at *:52207.
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:16:59.367][[::1]:34794] client connect
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:16:59.600][[::1]:34794] server connect github.com:443 >
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:16:59.944] [REWRITE] https://github.com/yueyinqiu -> h>
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:17:00.186][[::1]:34794] server connect gh-proxy.org:44>
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:17:00.529][[::1]:34794] Lowercased 'Host' header as up>
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:17:00.529][[::1]:34794] Lowercased 'Origin' header as >
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [19:17:02.162] [RESPONSE] https://gh-proxy.org/https://git>
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]: [::1]:34794: GET https://gh-proxy.org/https://github.com/y>
Jul 12 19:17:02 earth-latitude-7490 mitmdump[1023]:  << HTTP/2.0 404 Not Found 4.9k
```
However the following script is still connecting the network directly and my mitmproxy didn't log anything (indicating it's truely unused):
```sh
mkdir -p /run/systemd/system/nix-daemon.service.d/
tee /run/systemd/system/nix-daemon.service.d/override.conf << EOF
[Service]
Environment="https_proxy=http://localhost:52207"
Environment="http_proxy=http://localhost:52207"
Environment="all_proxy=http://localhost:52207"
EOF
systemctl daemon-reload
systemctl restart nix-daemon
nixos-rebuild switch --flake ".#$(hostname)"
```

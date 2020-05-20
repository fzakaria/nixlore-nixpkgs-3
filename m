From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 6.7.3 -> 7.0.0
Date: Wed, 20 May 2020 13:20:00 +0000
Message-ID: <88242.r415324732@nixpkgs.nixlore.dev>
In-Reply-To: <88242@nixpkgs.nixlore.dev>
References: <88242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88242#pullrequestreview-415324732
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on NixOS 20.03:

```
[matt@servnerr-3:~/src/nixpkgs]$ nix-build -A grafana                                                                                                                                              
these derivations will be built:                                                                                                                                                                   
  /nix/store/3w099kjh1m33zxfxmsxg8kn8mcry2px6-remove-references-to.drv                                                                                                                             
  /nix/store/jd0qyr47s5c0p1mzz2m08rphyskz7013-source.drv                                                                                                                                           
  /nix/store/gf1ck2a6pq9pbzmj1wi1l77q5ysdy6ji-grafana-7.0.0-go-modules.drv                                                                                                                         
  /nix/store/lda1cwfim1hsz0pd0wqn8c7fcig30486-grafana-7.0.0.linux-amd64.tar.gz.drv                                                                                                                 
  /nix/store/4s5js9kkhcvqnlcbl4kzai9fwkqdy85l-grafana-7.0.0.drv 

[...]

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0
shrinking /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0/bin/slow_proxy_mac
shrinking /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0/bin/slow_proxy
shrinking /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0/bin/grafana-server
shrinking /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0/bin/grafana-cli
shrinking /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0/bin/alert_webhook_listener
strip is /nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0/bin
patching script interpreter paths in /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0
checking for references to /build/ in /nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0...
/nix/store/53a65a2gapdyagc5vpp6k6kh99saqqy5-grafana-7.0.0

[matt@servnerr-3:~/src/nixpkgs]$ ./result/bin/grafana-server -v
Version 7.0.0 (commit: NA, branch: master)
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>

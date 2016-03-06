From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana service broken in master
Date: Sun, 06 Mar 2016 19:55:05 +0000
Message-ID: <13718.c192974357@nixpkgs.nixlore.dev>
In-Reply-To: <13718@nixpkgs.nixlore.dev>
References: <13718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13718#issuecomment-192974357
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffing the .service files for those two commits:

```
--- good.service    2016-03-06 20:52:04.938389068 +0100
+++ bad.service 2016-03-06 20:52:00.989553608 +0100
-Environment="GF_SERVER_STATIC_ROOT_PATH=/nix/store/51mb47ym16b8ipk56w3w26rs6wnamd9j-go1.5-grafana-v2.6.0-bin/share/grafana/public"
+Environment="GF_SERVER_STATIC_ROOT_PATH=/nix/store/dm30kl4i3kmp1gdmiapkl54rhi000a3y-go1.5-grafana-v2.6.0/share/grafana/public"
```

The path listed in bad.service doesn't exist, whereas the one in good.service does exist.

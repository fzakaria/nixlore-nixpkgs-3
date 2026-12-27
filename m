From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: josm: Request to add GDK_SCALE as option
Date: Sun, 27 Dec 2026 06:05:03 +0000
Message-ID: <607932.c8113461879@nixpkgs.nixlore.dev>
In-Reply-To: <607932@nixpkgs.nixlore.dev>
References: <607932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607932#issuecomment-8113461879
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try:
```nix
josm.override { extraJavaOpts = "-Djosm.restart=true -Djava.net.useSystemProxies=true -Dsun.java2d.uiScale=3.0"; }
```

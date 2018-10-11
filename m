From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Thu, 11 Oct 2018 16:40:11 +0000
Message-ID: <48188.r163909679@nixpkgs.nixlore.dev>
In-Reply-To: <48188@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#pullrequestreview-163909679
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to your changes but there is also a problem with TLS transport since the server cert is only valid for **vanheusden.com** and not _www_.vanheusden.com

So `src.url` and `meta.homepage` also need updating:
```nix
url = "https://vanheusden.com/httping/${name}.tgz";
```
```nix
homepage = https://vanheusden.com/httping/
```

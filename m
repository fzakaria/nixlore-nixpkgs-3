From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Darwin fixes
Date: Mon, 05 Sep 2016 22:25:51 +0000
Message-ID: <18063.c244817313@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063#issuecomment-244817313
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on python3.5-jupyter and I'm having problems building fontforge. Are [your changes](https://github.com/NixOS/nixpkgs/pull/18063/commits/dc8d8e9efac3a202fbc2bb552c985a4fdcfdfb00) already working? Even with your patch I'm getting:

```
configure: error: Package requirements (pango >= 1.10 pangoxft) were not met:

No package 'pango' found
No package 'pangoxft' found
```

However if I add `pango` to buildInputs unconditionally, I get

```
error: infinite recursion encountered, at undefined position
```

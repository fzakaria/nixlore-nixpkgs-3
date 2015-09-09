From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update argyllcms
Date: Wed, 09 Sep 2015 22:31:19 +0000
Message-ID: <9691.c139063229@nixpkgs.nixlore.dev>
In-Reply-To: <9691@nixpkgs.nixlore.dev>
References: <9691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9691#issuecomment-139063229
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's blocking curl by user agent, adding the following to fetchurl should work:

```
curlOpts = "--user-agent ''";
```

e.g. `curl --user-agent "" http://www.argyllcms.com/Argyll_V1.8.2_src.zip` works, but without overriding the user agent I get a 406.

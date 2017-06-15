From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd service: fix mod_perl by refering to apacheHttpdPackages
Date: Thu, 15 Jun 2017 10:43:07 +0000
Message-ID: <26579.c308695693@nixpkgs.nixlore.dev>
In-Reply-To: <26579@nixpkgs.nixlore.dev>
References: <26579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26579#issuecomment-308695693
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for `mellon` it is referenced like this:
```
optional mainCfg.enableMellon { name = "auth_mellon"; path = "${pkgs.apacheHttpdPackages.mod_auth_mellon}/modules/mod_auth_mellon.so"; }
```
`mod_perl` references it like this:
```
optional enablePerl { name = "perl"; path = "${mod_perl}/modules/mod_perl.so"; }
```

i wonder if this should be unified.  your patch looks fine to me. did you check already that perl works now?

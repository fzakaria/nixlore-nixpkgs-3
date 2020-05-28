From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Thu, 28 May 2020 16:17:48 +0000
Message-ID: <73795.c635449432@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-635449432
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Ah, right. If the concern is that user provided fontconfig config files will be incompatible between versions then would it be possible to include some `50-versioned-user.conf` in the package that contains something like
```xml
<fontconfig>
  <include ignore_missing="yes" prefix="xdg">fontconfig/2.13/conf.d</include>
  <include ignore_missing="yes" prefix="xdg">fontconfig/2.13/fonts.conf</include>
</fontconfig>
```
? I guess it would be a bit non-standard but perhaps it wouldn't break anything? Then HM could easily put the generated config there (as well).

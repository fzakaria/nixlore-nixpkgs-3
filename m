From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only english language available in plasma regional settings
Date: Wed, 06 Jan 2021 23:58:11 +0000
Message-ID: <33987.c755786092@nixpkgs.nixlore.dev>
In-Reply-To: <33987@nixpkgs.nixlore.dev>
References: <33987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33987#issuecomment-755786092
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that adding the locales I wanted to `i18n.supportedLocales` solves the issue. However this is documented as being `"all"` which should contain all locals. However setting it explicitly to `"all"` does resolve the issue. So I don't know why the default is being changed.

```
i18n.supportedLocales = ["all"];
```

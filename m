From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Mon, 15 Aug 2016 14:16:27 +0000
Message-ID: <17738.c239812937@nixpkgs.nixlore.dev>
In-Reply-To: <17738@nixpkgs.nixlore.dev>
References: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738#issuecomment-239812937
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the existing MODULE_DIRS environments were ugly and people will get it wrong/inconsistent again, so I'd prefer to avoid that.

@shlevy How about a compile-time default? E.g. `--with-default-module-path=/run/current-system/kernel-modules/lib/modules:/run/booted-system/kernel-modules/lib/modules`

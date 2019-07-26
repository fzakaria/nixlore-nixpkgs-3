From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unzip: CVE-2019-13232"
Date: Fri, 26 Jul 2019 06:35:54 +0000
Message-ID: <65393.c515328783@nixpkgs.nixlore.dev>
In-Reply-To: <65393@nixpkgs.nixlore.dev>
References: <65393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65393#issuecomment-515328783
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From a security standpoint it makes no sense to keep this patch in. The only thing it will do is push people to keep their OS out of date because they literally can't install anything that depends on Lua (or pick your favorite cluster of breakage) otherwise.

Depends, if these are really broken/vulnerable zip files, it makes sense to put in the work and fix it for good. Other distributions will pick it up sooner or later too.

> [dtzWill@93a8985](https://github.com/dtzWill/nixpkgs/commit/93a8985bf5696cce25824cb95c70a07b779e98a6) is how I did it, FWIW.

Oh, interesting, maybe this makes sense instead of the whole revert? I did not try this one yet, but looks like debian has it in and see some legit failures too. For example, the jar issues are legit (as per they are using broken archives), as pointed out https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=931895#73

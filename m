From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: Change python3 ver setting, add nogui version
Date: Fri, 01 May 2015 18:57:04 +0000
Message-ID: <7619.c98205346@nixpkgs.nixlore.dev>
In-Reply-To: <7619@nixpkgs.nixlore.dev>
References: <7619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7619#issuecomment-98205346
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I have changed things around a bit. I was going to go with completely rewriting the `edf` stuff into simple with statements using arguments to the expression, but the `config.` stuff was simpler in the long run.

There is also now two new variables you can pass to the `vim_configurable` expression, `extraInputs` and `extraFlags`, for enabling special features via overrides. It will allow users to customise the Vim package even more, without the need to request flags be added to the expression in NixOS/nixpkgs.

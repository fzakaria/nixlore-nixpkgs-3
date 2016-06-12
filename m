From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss service: init at 16.3
Date: Sun, 12 Jun 2016 12:40:26 +0000
Message-ID: <16132.c225430233@nixpkgs.nixlore.dev>
In-Reply-To: <16132@nixpkgs.nixlore.dev>
References: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132#issuecomment-225430233
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the manual would be the right place, but I'm also unsure whether we want an article for every small service there.
For "self-contained" services adding a section to the manual is probably not of much value. But since this service needs quite some manual configuration to make it work, the module itself isn't really useful without the config snippets _somewhere_.

Of course it would be even better if the module could be made as self-contained as possible:
- Could setup the nginx vhost (depends on #15862)
- Could setup the pool for phpfpm
- Postgresql / Mysql if local :question: 

One more thing: Why did you write a derivation for the config file?

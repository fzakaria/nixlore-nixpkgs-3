From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Sat, 03 Jun 2017 12:24:59 +0000
Message-ID: <26350.c305971908@nixpkgs.nixlore.dev>
In-Reply-To: <26350@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#issuecomment-305971908
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a small gotcha w.r.t. `jmx`; it's not _actually_ an integration so something like `{ name = "jmx"; }` would not work as it would not find a default configuration. However `{ name "jmx"; config = "..."; }` should work just fine.

Edit:

I should also mention that I don't use the JMX stuff so I have 0 idea if that part still works on 5.13.x actually.

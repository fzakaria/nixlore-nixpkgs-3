From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMaven: Check for authenticated attribute
Date: Thu, 26 Jul 2018 16:51:05 +0000
Message-ID: <44091.c408162497@nixpkgs.nixlore.dev>
In-Reply-To: <44091@nixpkgs.nixlore.dev>
References: <44091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44091#issuecomment-408162497
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work for you though? I've just tried it on the K repo and it didn't.

It does not, because of NixOS/mvn2nix-maven-plugin#15.

I fixed that, and it still does not work because maven will always resolve the `mvn2nix` dependencies *before* it runs the tool. There will always ALWAYS be cached dependencies that `mvn2nix` will miss if your package has transitive dependencies in common with `mvn2nix`.

I think the only way forward is to fetch the dependencies through maven itself. I am working on that now. I am still having problems because the K `pom.xml` file doesn't actually list all its dependencies, but that is a much simpler problem!

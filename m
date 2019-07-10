From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Wed, 10 Jul 2019 20:06:52 +0000
Message-ID: <64594.c510208931@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#issuecomment-510208931
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After opening this PR I discovered that:

- I misunderstood the `passwordFile` option and over-complicated how I implemented it;
- I needed to take additional steps to get nscd to reload its caches when using this mode;
- and the steps that `update-users-groups.pl` took to get nscd to reload its caches are not necessary.

I've force-pushed fixes for these issues.

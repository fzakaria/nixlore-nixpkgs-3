From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Home Directory Permissions
Date: Tue, 20 Aug 2024 02:30:32 +0000
Message-ID: <10888.c2297847906@nixpkgs.nixlore.dev>
In-Reply-To: <10888@nixpkgs.nixlore.dev>
References: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888#issuecomment-2297847906
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the home dir under 0700 makes [any `enableUserDir` NixOS option](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=enableUserDIr) defunct on its own. E.g. `httpd` has always been very handy to serve `~/public_html` as `/~$USER`. [NixOS has an option for it](https://search.nixos.org/options?channel=unstable&show=services.httpd.virtualHosts.%3Cname%3E.enableUserDir&from=0&size=50&sort=relevance&type=packages&query=enableUserDIr), but it doesn't work on its own (without messing with tmpfiles rules), which I think is a bug. I'd appreciate it if #50857 could be reconsidered for inclusion.

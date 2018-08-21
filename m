From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 21 Aug 2018 07:33:30 +0000
Message-ID: <44086.c414578719@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-414578719
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt, I guess for now using Django is OK.

`/var/lib/paperless` should be owned by a real user, so adding a new user to `ids.nix` is necessary.

What about adding another `ExecStart` line to run the unprivileged migration process? Or even extract it to another systemd oneshot service?

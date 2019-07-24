From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fortify hardening still overrides debug builds in many cases
Date: Wed, 24 Jul 2019 12:16:33 +0000
Message-ID: <60919.c514607120@nixpkgs.nixlore.dev>
In-Reply-To: <60919@nixpkgs.nixlore.dev>
References: <60919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60919#issuecomment-514607120
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a more universal workaround, one might want to use the catch-all

    hardeningDisable = [ "all" ];

for example when the build error is

    cc1plus: error: -Wformat-security ignored without -Wformat [-Werror=format-security]

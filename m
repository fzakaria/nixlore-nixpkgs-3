From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.8 -> 7.2.10, 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 13:57:25 +0000
Message-ID: <46694.c421574593@nixpkgs.nixlore.dev>
In-Reply-To: <46694@nixpkgs.nixlore.dev>
References: <46694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46694#issuecomment-421574593
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an upstream bug: https://bugs.php.net/bug.php?id=76826 . Apparently this is about the intl extension. Maybe we can disable it on Darwin until this bug is fixed?

Let's try `intlSupport ? (config.php.intl or true) and !stdenv.isDarwin`

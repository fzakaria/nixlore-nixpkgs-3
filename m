From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Sun, 19 Apr 2015 01:28:29 +0000
Message-ID: <7446.c94219197@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-94219197
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expanding on what @Phreedom said...

It should be noted that the `config` method is discouraged.  Using the `config` method doesn't allow overriding specific derivations (typically in cases where there are multiple versions of a package).  The `config` method should typically only be used for global configuration options, not per package configuration options.

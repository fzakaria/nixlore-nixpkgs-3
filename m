From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.dbus: multiple addresses patch
Date: Thu, 12 Sep 2019 00:06:23 +0000
Message-ID: <68529.c530611689@nixpkgs.nixlore.dev>
In-Reply-To: <68529@nixpkgs.nixlore.dev>
References: <68529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68529#issuecomment-530611689
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain either, so I opened rblaze/haskell-dbus#37 :)
Anyway, they have basically `getenv "DBUS_SESSION_BUS_ADDRESS" >>= parseAddress`, and at the same time they bundle a `parseAddresses` (which this patch uses) which is for some reason used nowhere internally.
So if that address format is legal, it should be properly supported (and probably not like in this patch, but by trying each of them in sequence on failure).

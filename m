From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Fri, 11 May 2018 15:45:03 +0000
Message-ID: <39981.c388402863@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-388402863
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about proper structure of overrides for Nixpkgs nowadays.

Reimporting nixpkgs replacing user overlays with a sage-related one may
also be counterintuitive.

I am pretty sure you want something like:

self: super: rec {
  pkg1 = super.pkg1.override {…};

  callPackage = super.newScope self;

  pkg2 = callPackage … { };
}

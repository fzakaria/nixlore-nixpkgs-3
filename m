From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qt57: add darwin support + add new modules
Date: Tue, 02 Aug 2016 08:56:43 +0000
Message-ID: <17328.c236844872@nixpkgs.nixlore.dev>
In-Reply-To: <17328@nixpkgs.nixlore.dev>
References: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328#issuecomment-236844872
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adolfogc That issue is about a greater refactoring of nixpkgs itself. For packages, the rule is currently as follows:
- everything that should be build for the platform where the output is run should be in `buildInputs` (so libraries the output depends on, etc)
- everything that should be build for the platform on which the _compile_ happens should be in `nativeBuildInputs` (so build tools, etc)

This is what should be used for the time being. If that nixpkgs refactoring happens, then it will change, but since that is not yet the case, you should stick to the current meaning of these attributes.

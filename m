From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebtables: restore legacy commands
Date: Sun, 15 Mar 2020 14:22:46 +0000
Message-ID: <81545.c599216740@nixpkgs.nixlore.dev>
In-Reply-To: <81545@nixpkgs.nixlore.dev>
References: <81545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81545#issuecomment-599216740
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably be done [like this](https://github.com/NixOS/nixpkgs/pull/66953) to support both variants and make a switch at some point.
> Also related: #81172

Perhaps. I don't quite see the purpose. If a package depends on nftables and not ebtables, should it not just replace ebtables with nftables or vice versa? That's the mechanism we have for choosing different packages. Is there a use-case for a package or system depending on both the new nftables commands and the old ebtables commands simultaneously, by both being present and named differently?

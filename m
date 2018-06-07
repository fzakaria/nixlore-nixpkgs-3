From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: use curl with c-ares resolver
Date: Thu, 07 Jun 2018 02:44:01 +0000
Message-ID: <41609.c395275001@nixpkgs.nixlore.dev>
In-Reply-To: <41609@nixpkgs.nixlore.dev>
References: <41609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41609#issuecomment-395275001
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this a lot, but c-ares means no support for glibc's nss plugins that are sometimes used for mdns/NIS/maybe-other-things.

I don't know how important that is for fetchurl, or if such things are expected to work with Nix (presumably they wouldn't in a sandbox, so only builtins.fetchurl?), but thought I'd mention it.

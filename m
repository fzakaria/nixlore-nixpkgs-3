From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/etc: sanitize /etc setup script
Date: Fri, 08 Jan 2021 10:24:13 +0000
Message-ID: <41276.c756677418@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276#issuecomment-756677418
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just set `__structuredAttrs` here and then obtain the values from `json` with `jq`?

**edit:** ah no `jq` needed, I just discovered `.attrs.sh`. Sadly, I also just discovered that structured attributes require support in `stdenv`..

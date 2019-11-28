From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Remove lots of pygtk using software
Date: Thu, 28 Nov 2019 01:07:38 +0000
Message-ID: <74295.c559301611@nixpkgs.nixlore.dev>
In-Reply-To: <74295@nixpkgs.nixlore.dev>
References: <74295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74295#issuecomment-559301611
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presumably a lot of these packages actually still work as-is?

They do not. pygtk no longer builds with current pango.

We have these options:

1. Staying at pango 1.43 and having to backport all the CVE fixes. (That is what we are doing now: https://github.com/NixOS/nixpkgs/pull/71660)
2. Duplicating pango fixed at the old version and all its reverse dependencies and having pygtk apps use that. (That is what https://github.com/NixOS/nixpkgs/pull/74282 attempted before realizing that reverse dependencies need to be duplicated as well.)
3. Reviving pygtk ourselves, fixing all the incompatibilities. (It looks like this is the direction we are going: https://github.com/NixOS/nixpkgs/pull/74282#issuecomment-559125236)
4. Mark pygtk as broken or drop it completely. (This would be the most pleasant variant for us.)

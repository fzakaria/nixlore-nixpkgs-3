From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Sat, 12 Dec 2026 22:05:46 +0000
Message-ID: <601375.c7660815793@nixpkgs.nixlore.dev>
In-Reply-To: <601375@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375#issuecomment-7660815793
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212220546.KkhNyvCCBt1N9Pxr5sEJ1nEJhXEefx2R-0npzTPBuBE@z>

> ```suggestion
>     url = "https://web.archive.org/web/20261212135413/https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
> ```
>
> Nitpick, LGTM otherwise.

I also thought about doing this but decided against it since (to me)
this implies the archive url is dynamic, whereas it actually needs to be
fully replaced each update.

Yes, the version string is always going to be contained, but *this exact
url* will never contain another version string. So hard coding feels
more natural to me here.

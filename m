From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: restrict network access to Gotenberg & Tika
Date: Mon, 21 Dec 2026 02:56:51 +0000
Message-ID: <605296.c7900077188@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296#issuecomment-7900077188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221025651.6YR0XZOKPVATjVyAS-H_9WTsAnIsJhvcLvEu6BdeQ70@z>

I thought a bit more about this. For gotenberg this is mainly extra safety, but with worse error ux. It already does not allow remote content.

For tika: it should not allow remote fetching per default unless you enable extra insecure features. And while researching that I found out that we are on a super old version from 2025 with CVEs, so updating that is much more important.

So I think the best way forward here would probably be an extended configureTika description which mentions the code you can set to further restrict networking or we write it in the manual. I really want to avoid more custom code for the paperless and related modules as it is already challenging to support in its current form with eg the exporter which has been broken already for months before someone noticed. 😅

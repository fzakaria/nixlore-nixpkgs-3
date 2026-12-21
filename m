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

I thought a bit more about this. For gotenberg this is mainly extra safety, but with worse error ux. It already does not allow remote content.

For tika: it should not allow remote fetching per default unless you enable extra insecure features. And while researching that I found out that we are on a super old version from 2025 with CVEs, so updating that is much more important.

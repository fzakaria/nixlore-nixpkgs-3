From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix CVE-2026-146567
Date: Fri, 18 Dec 2026 05:26:06 +0000
Message-ID: <603805.c7831235087@nixpkgs.nixlore.dev>
In-Reply-To: <603805@nixpkgs.nixlore.dev>
References: <603805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603805#issuecomment-7831235087
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should backport this. Backporting it to the current stable release will break authn and authz for anyone running Entra. For mitigation on the 26.11, users can set `use_fully_qualified_names = true`.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: mark as insecure; fixes #77503 (kinda)
Date: Sat, 22 Feb 2020 07:38:38 +0000
Message-ID: <80746.c589929010@nixpkgs.nixlore.dev>
In-Reply-To: <80746@nixpkgs.nixlore.dev>
References: <80746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80746#issuecomment-589929010
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd propose keeping `openssl_1_0_2` in 20.03 as-is (and mark it as insecure if/when there's an advisory without a fix)

My rationale for doing it now is to avoid "surprises" for our users during the maintenance cycle.  People will expect such regressions when switching to 20.03 but not at some point months after official release.  Therefore I'd prefer to either deprecated before release in some way or "promise" that it will keep working (and reasonably secure) during whole 20.03.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Wed, 10 Jun 2020 06:17:08 +0000
Message-ID: <88946.c641749836@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-641749836
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect I'll revert #84032 in staging-next for now.  I tried to fix the other kernels for a couple dozen minutes but I failed.  Other options were to block the staging-next cycle (including security stuff) or break those kernel builds, and I don't like either, given that the bug has apparently been there for so long.  Fixes generally shouldn't be merged (to staging) until such regressions are solved.

Also /cc @flokli (who merged it).

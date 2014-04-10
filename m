From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Thu, 10 Apr 2014 09:34:44 +0000
Message-ID: <2187.c40059417@nixpkgs.nixlore.dev>
In-Reply-To: <2187@nixpkgs.nixlore.dev>
References: <2187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2187#issuecomment-40059417
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it will be more general to actually pretend the time is fixed to 1970-01-01 00:00, e.g. #2196.

But it may also be useful to detect when builders try to access date/time.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: 38.3.0 -> 38.4.0
Date: Fri, 25 Dec 2015 16:29:28 +0000
Message-ID: <11319.c167248770@nixpkgs.nixlore.dev>
In-Reply-To: <11319@nixpkgs.nixlore.dev>
References: <11319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11319#issuecomment-167248770
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetchurl hashes are needed during _evaluation_ time. It's considered impolite in nixpkgs when evaluation depends on some derivation results, as it means "building" happens even when you `--dry-run`, etc.

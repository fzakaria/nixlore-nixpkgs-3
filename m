From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Fri, 03 Aug 2018 09:50:11 +0000
Message-ID: <17769.c410204611@nixpkgs.nixlore.dev>
In-Reply-To: <17769@nixpkgs.nixlore.dev>
References: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769#issuecomment-410204611
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the libc is unconditionnaly included due to the https://github.com/NixOS/nixpkgs/blob/29387fbbe98c6ad0c554dd2ccfc81456b2ec5419/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L25

-> https://github.com/NixOS/nixpkgs/blob/29387fbbe98c6ad0c554dd2ccfc81456b2ec5419/pkgs/build-support/cc-wrapper/add-flags.sh#L34 call

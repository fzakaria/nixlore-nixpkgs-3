From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 16:20:39 +0000
Message-ID: <87083.c624747925@nixpkgs.nixlore.dev>
In-Reply-To: <87083@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#issuecomment-624747925
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `-lcnbpcmcm`

The error must be that some environment variable is not set. The correct library name should be e.g. `-lcnbpcmcm402`, where 402 corresponds to some model id. I guess this works in the `nix-shell` because it persists some environment variables differently?

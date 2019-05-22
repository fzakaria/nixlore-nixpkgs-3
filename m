From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fixDarwinDylibNames fails for some libraries
Date: Wed, 22 May 2019 13:17:33 +0000
Message-ID: <59925.c494797902@nixpkgs.nixlore.dev>
In-Reply-To: <59925@nixpkgs.nixlore.dev>
References: <59925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59925#issuecomment-494797902
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jacereda stdenv setup hook already [makes everything writable in fixupPhase for similar reasons](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1113-L1117).

Can you move whatever call of `fixDarwinDylibNames` into that phase?

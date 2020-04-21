From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: sha256 depends on name
Date: Tue, 21 Apr 2020 19:02:25 +0000
Message-ID: <85703.c617354006@nixpkgs.nixlore.dev>
In-Reply-To: <85703@nixpkgs.nixlore.dev>
References: <85703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85703#issuecomment-617354006
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue it's debatably nice behavior.  While depending on more things is a bad thing in general, in this case if the name/version change the cargoSha256 is always going to change as well, and by depending on `name` explicitly we can give the `cargoDeps` package a more useful store path name than just "/nix/store/<hash>-source".

I was considering making `fetchFromGitHub` behave this way as well, though since that'd have huge scope it'd need widespread discussion and agreement.

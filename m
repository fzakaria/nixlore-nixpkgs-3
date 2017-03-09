From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to turn of stripping globally
Date: Thu, 09 Mar 2017 14:10:54 +0000
Message-ID: <22799.c285360924@nixpkgs.nixlore.dev>
In-Reply-To: <22799@nixpkgs.nixlore.dev>
References: <22799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22799#issuecomment-285360924
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just define `makeUnstrippedDerivation = {...} @ args : makeDerivation (args // {dontStrip = true;});`

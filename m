From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Developing golang in nix. Advise needed
Date: Mon, 11 Dec 2017 19:44:10 +0000
Message-ID: <13670.c350835666@nixpkgs.nixlore.dev>
In-Reply-To: <13670@nixpkgs.nixlore.dev>
References: <13670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13670#issuecomment-350835666
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is still not quite working yet for sub-packages.

Dependencies are correctly getting placed on `$GOPATH` (as per you snippet above), but the whole source folder is not. This means that you can't import a sub-package using the whole `goPackagePath`. Note that this works correctly for `nix-build`, only `nix-shell` is affected.

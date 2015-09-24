From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option defaults referring to store paths should display in manual
Date: Thu, 24 Sep 2015 19:14:16 +0000
Message-ID: <10039.c143022946@nixpkgs.nixlore.dev>
In-Reply-To: <10039@nixpkgs.nixlore.dev>
References: <10039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10039#issuecomment-143022946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might do the context discarding as before 5b8dae8ef3 and then delete `/nix/store/hash-` substrings (during eval-time). It would likely be relatively expensive, unless we restrict it to the beginnings of defaults, but that seems to be vast majority in 89e9837.

Perhaps a cleaner way would be to have something like `"${config.sanitizeDrv pkgs.foo}/bar/baz"`. The `sanitizeDrv` function would normally be an identity but for manual it would e.g. return `.name` instead (or perhaps some other hack in case the argument didn't have `.name`, e.g. the same strategy of discarding context and deleting hash).

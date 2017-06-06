From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Tue, 06 Jun 2017 10:00:43 +0000
Message-ID: <24744.c306439514@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-306439514
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taktoa we're interested in this project at https://github.com/input-output-hk as well - maybe we could have quick chat and join some forces :)

we invested a bit of time into parallel GC and general GHC option tuning for scaling the compilation into multiple cores: https://github.com/input-output-hk/iohk-nixops/pull/49/files

Indeed linking takes a hell lot of time, but `buildTarget` fix in Cabal master will help a lot, limiting what executables are built for the given package.

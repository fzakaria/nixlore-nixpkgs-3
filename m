From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Sun, 14 Jan 2018 18:39:57 +0000
Message-ID: <23601.c357532024@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-357532024
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with putting this in `nix-profile*.sh`. That script sets what is needed to run builds with the package manager. Man pages is a separate issue. As I wrote in https://github.com/NixOS/nix/pull/1782 we just got rid of `ASPELL_PATH` as well. 

The solution is to build a derivation that wraps e.g. `man` and sets the env var accordingly, similar as what is done with `aspell`.

For user friendliness installers could be made that, as part of the installation process, would install these derivations.

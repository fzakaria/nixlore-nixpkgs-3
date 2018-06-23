From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Sat, 23 Jun 2018 14:06:48 +0000
Message-ID: <42407.c399680779@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-399680779
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc failures seem to be due to wanting to execute `opt` which doesn't work on cross since llvm is a `propagatedBuildInput` -- we'll need to plumb in the path to a build-native `opt` or so?

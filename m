From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds use C-specific flags during Fortran builds
Date: Mon, 05 Nov 2018 20:40:15 +0000
Message-ID: <27218.c436026885@nixpkgs.nixlore.dev>
In-Reply-To: <27218@nixpkgs.nixlore.dev>
References: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218#issuecomment-436026885
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always add ```hardeningDisable = [ "format" ];``` to a derivation to disable this. Otherwise, though, we don't know ahead of time what language gcc is being used to compile for. Since this isn't a fatal error, I think it is best to disable this on a case-by-case basis. Hardening is still nice to have in fortran even if it doesn't work in this case.

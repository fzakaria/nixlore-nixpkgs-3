From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Wed, 29 Jan 2020 15:13:32 +0000
Message-ID: <78775.c579800974@nixpkgs.nixlore.dev>
In-Reply-To: <78775@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#issuecomment-579800974
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, this package I don't believe is quite ready to be merged, because when I install it a shell-hook error message is complaining about the lack of `find` in the path. Because `findutils` is part of the `propagatedBuildInputs` and the standard environment, I don't know how else to ensure that it's available to the shell-hook.  So a point in the right direction would be appreciated.

Also this pull request changed `buildInputs` to `propagatedBuildInputs` because you compile against Geant4, so it's normally useful to have these packages available, but it could be a little bit more judicious as to what should be a `propagatedBuildInput` or not.

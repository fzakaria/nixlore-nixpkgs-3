From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Downgrade glibc in FHS user environment
Date: Tue, 13 Nov 2018 04:40:15 +0000
Message-ID: <26167.c438133518@nixpkgs.nixlore.dev>
In-Reply-To: <26167@nixpkgs.nixlore.dev>
References: <26167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26167#issuecomment-438133518
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I don't know if it's the cause of your issue, but your `runScript` definition is using the top-level (new) `pkgs`, not the one provided to the `FHSUserEnv`. I'd suggest calling either the top-level `pkgs` or the one used in the `multiPkgs` function something else -- shadowing variable names is always a problem just waiting to happen.

From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termite sets unknown TERM variable
Date: Sun, 19 Jun 2016 21:20:49 +0000
Message-ID: <8473.c227020987@nixpkgs.nixlore.dev>
In-Reply-To: <8473@nixpkgs.nixlore.dev>
References: <8473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8473#issuecomment-227020987
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it's part of the nixos modules mechanism. As part of the `environment.profileRelativeEnvVars` variable it will look into all the packages with a `share/terminfo` folder and populate the environment variable accordingly. I think we should move that on a package level to support the user scenario like you remarked.

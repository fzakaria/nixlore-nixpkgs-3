From: "servalcatty" <servalcatty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: init at 4.21.3
Date: Wed, 27 Nov 2019 18:21:45 +0000
Message-ID: <66089.c559201026@nixpkgs.nixlore.dev>
In-Reply-To: <66089@nixpkgs.nixlore.dev>
References: <66089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66089#issuecomment-559201026
X-GitHub-Login: servalcatty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam 
`buildGoModule` works. Thanks.

But since two modules `v2ray.com/core/main` and `v2ray.com/core/infra/control/main` have the same name part, using `subPackages` will overwrite outputs.
I don't know how to pass different `-o` flags between two builds.

So now I just keep the custom build and install phases.

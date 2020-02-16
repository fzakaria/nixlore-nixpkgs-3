From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sun, 16 Feb 2020 21:01:50 +0000
Message-ID: <80075.c586752238@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-586752238
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer @kalbasit, I realized that using `buildGoModule` with subpackage we don't need `flutterEngine` lib anymore, because hover uses docker to **cross-build** when running the binary :D
> This makes things a lot easier and compatible with `darwin`!
> 
> ![image](https://user-images.githubusercontent.com/7820865/74612104-0c277e80-50e1-11ea-98f6-8641fc3c93fc.png)
> 
> Sorry for realizing that after so many changes :/

Is that how it's supposed to be installed on Mac? It actually requires Docker to be installed first? Docker does not come pre-intalled on Mac, so I wonder if we need to wrap the binary with a check for Docker.

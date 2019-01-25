From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undeclared identifier '__inline_isnanl' on Darwin
Date: Fri, 25 Jan 2019 20:56:52 +0000
Message-ID: <54586.c457725244@nixpkgs.nixlore.dev>
In-Reply-To: <54586@nixpkgs.nixlore.dev>
References: <54586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54586#issuecomment-457725244
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is `MACOSX_DEPLOYMENT_TARGET` set to `10.10` on my machine in the env-vars when running a build when `10.7` is the highest supported?
This is the reason the package I am building is trying to get this symbol as it thinks it's available. Otherwise it would have chosen a compatible symbol to the older version.

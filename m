From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Sun, 27 Jan 2019 20:21:33 +0000
Message-ID: <52654.c457950752@nixpkgs.nixlore.dev>
In-Reply-To: <52654@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#issuecomment-457950752
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to run it on my server, and it compiles, but running `syncserver` crashes with `pyramid.exceptions.ConfigurationError: 'acl' is not supported`. This exception is raised from the `cornice` package, which has version `3.4.2` in nixpkgs but is required version `0.17` from `serversyncstorage`.

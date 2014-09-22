From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow ansible to install on darwin platforms
Date: Mon, 22 Sep 2014 14:32:57 +0000
Message-ID: <4207.c56381732@nixpkgs.nixlore.dev>
In-Reply-To: <4207@nixpkgs.nixlore.dev>
References: <4207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4207#issuecomment-56381732
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`platforms.linux` is a list, so you should write `platforms.linux ++ [ "x86_64-darwin" ]` instead of `[ platforms.linux "x86_64-darwin" ]`.

You could also write `platforms = platforms.all` to remove the restriction altogether.

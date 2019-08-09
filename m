From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Fri, 09 Aug 2019 13:23:16 +0000
Message-ID: <65698.c519917204@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-519917204
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that DynamicUser is only intended for services that don't have persistent state.

Incorrect.  It's only meant for services that don't share state _between_ services. Persistent state is definitely possible, as long as it's defined through `StateDirectory=,CacheDirectory=,LogDirectory=` etc

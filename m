From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 19:16:52 +0000
Message-ID: <45727.c417072507@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417072507
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm for the record I'm fine with doing `any (lib.meta.platformMatch stdenv.hostPlatform) dependency.meta.platforms`. That solves @dezgeg's stated issues, while retaining my and @oxij's principle of encapsulation where *optional* dependencies can succinctly be used when "roughly available" without the duplication of information of what the "available" conditions are. A fine compromise.

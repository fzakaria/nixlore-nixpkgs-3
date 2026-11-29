From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Sun, 29 Nov 2026 20:02:41 +0000
Message-ID: <555734.c7261760816@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#issuecomment-7261760816
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129200241.aCuUw66JQiJRpIEKjbpn7UTNeGyRnks2CVnYI7sapOg@z>

I haven't taken a look at all the usages in particular, but I expect an incremental approach would work well. I built myself some tooling and process for my structuredAttrs-by-default work, which I guess would work here too.
Basic idea is to use some tooling to identify instances that are staging size and change them individually to reduce the amount of rebuilds (starting with stdenv), then throw some tooling at the rest to find any breakages/changes in bulk. When they are fixed, enable by default and remove the then unnecessary manual switches.
I expect buildEnv to be relatively nice for this based on basically no rebuild time for the staging time so long you don't build the reverse closure and grep only showing ~300 direct instances.

I'd be happy to run my stuff against this some time next week if you want.

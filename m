From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's impossible to override expressions that have "meta.broken = true" set.
Date: Fri, 19 Jan 2018 14:17:19 +0000
Message-ID: <7541.c358977719@nixpkgs.nixlore.dev>
In-Reply-To: <7541@nixpkgs.nixlore.dev>
References: <7541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7541#issuecomment-358977719
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this is the `haskell-updates` jobset -- not `trunk`. That jobset always had zero evaluation errors until the behavior changed. I suppose I can fix most of them by changing the generator to set `meta.hydraPlatforms = []` at the same time as `meta.broken = true`. This used to be implicit before ...

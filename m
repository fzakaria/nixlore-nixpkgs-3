From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam: tooling upgrade (rebar3, hex2nix, relx, etc)
Date: Mon, 11 Sep 2017 21:10:22 +0000
Message-ID: <29227.c328659551@nixpkgs.nixlore.dev>
In-Reply-To: <29227@nixpkgs.nixlore.dev>
References: <29227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29227#issuecomment-328659551
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux with sandboxed builds:

$ git log -n 6 --oneline

c041770 Add gleber to CODEOWNERs of beam-related packages.
52f8bec hex2nix: 0.0.5 -> 0.0.6
b8adacf relx-exe: 3.18.0 -> 3.23.1
c806641 pc: 1.2.0 -> 1.6.0
adbc1ed rebar3: 3.3.2 -> 3.4.3
90b3d2d qtox: drop gtk2 dependency

$ nix-shell -p nox --run "nox-review wip --against 90b3d2d"

==> We're in a git repo, trying to fetch it
Building in /tmp/gleber/nox-review-zvt88czh: hexRegistrySnapshot lfe rebar3 rebar3-open hex2nix relxExe
... [snip] ...
Result in /tmp/gleber/nox-review-zvt88czh
total 0
lrwxrwxrwx 1 gleber gleber 56 Sep 11 23:07 result -> /nix/store/6z1389kpniviix3z9qshkvvh6kx6jq87-hex-registry
lrwxrwxrwx 1 gleber gleber 53 Sep 11 23:07 result-2 -> /nix/store/6br5zdw59cf31jjnx4c55yldfa0p353c-lfe-1.2.1
lrwxrwxrwx 1 gleber gleber 56 Sep 11 23:07 result-3 -> /nix/store/v17rfryiaiw50jxl5v3fqqab8c990ib0-rebar3-3.4.3
lrwxrwxrwx 1 gleber gleber 56 Sep 11 23:07 result-4 -> /nix/store/j4xv8qr5pqmxbws8jx1pxl7d1kyckx83-rebar3-3.4.3
lrwxrwxrwx 1 gleber gleber 57 Sep 11 23:07 result-5 -> /nix/store/rqrc51l49sxigddjnnxnszv97sp21qpq-hex2nix-0.0.6
lrwxrwxrwx 1 gleber gleber 59 Sep 11 23:07 result-6 -> /nix/store/6xcsvpi5w50z0cnrvr0p65q6yq9shgwi-relx-exe-3.23.1

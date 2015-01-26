From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcm: Use Nix store path for RCM_LIB
Date: Mon, 26 Jan 2015 18:33:46 +0000
Message-ID: <5959.c71511794@nixpkgs.nixlore.dev>
In-Reply-To: <5959@nixpkgs.nixlore.dev>
References: <5959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5959#issuecomment-71511794
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it's fine. The original `rec` was added for no apparent reason. You could also have changed the url to use the rhs-name attribute in order to motivate the `rec` usage. Also, while not forbidden, the repo-local patch inclusion is frowned upon in nixpkgs, but you are the author and it is nix related. I however think that using sed in patchPhase to fix RCM_LIB would be more appropriate in this case, i.e. `sed -i -e "/^:.*RCM_LIB/d" -e "2iRCM_LIB=$out/share/rcm\\" bin/*`

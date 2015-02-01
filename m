From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3b misses cdrkit dependency
Date: Sun, 01 Feb 2015 16:37:28 +0000
Message-ID: <6002.c72371842@nixpkgs.nixlore.dev>
In-Reply-To: <6002@nixpkgs.nixlore.dev>
References: <6002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6002#issuecomment-72371842
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 95829c895998a5d365d91e975e47699abd924e33. I used `propagatedUserEnvPkgs` to propagate a dependency on `cdrkit`. Users who prefer the original cdrtools can override the `cdrtools` argument. This should not interfere with setuid root tools, which appear first on the path.

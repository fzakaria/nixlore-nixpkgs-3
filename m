From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack-1.6.3 needs unliftio-0.2.1.0
Date: Wed, 27 Dec 2017 16:48:35 +0000
Message-ID: <33097.c354141384@nixpkgs.nixlore.dev>
In-Reply-To: <33097@nixpkgs.nixlore.dev>
References: <33097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33097#issuecomment-354141384
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of `stack` was updated faster than the version of `unliftio` because the latter is guided by the LTS-10.x package set, which publishes updates only once per week, whereas updates to `stack` are taken directly from Hackage and make it into Nixpkgs more or less immediately. Normally, the update to stack would have been delayed to keep it building, but it appears that the build failure flew by under the radar, i.e. I just didn't notice it on Hydra before merging the update. 415bda6c8f4091c0894d922f442f19f31877bc20 will fix this issue once it lands on `master` (within a day or two at most).

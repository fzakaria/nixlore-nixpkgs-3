From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Sun, 17 Nov 2019 20:55:38 +0000
Message-ID: <71554.c554786125@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-554786125
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fix works perfectly for me, thanks! From what I could find, setcap is only necessary to enable async reprojection, which seems relatively new to SteamVR Linux and only supports AMD GPUs (which I unfortunately do not have right now anyway).

Would a slightly better workaround be to include each of the OpenGL libraries (I'm not sure how they get selected) in the Steam FHS library path? Or will the usual locations not be in the search path either

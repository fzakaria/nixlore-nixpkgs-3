From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Mon, 05 Aug 2019 16:46:18 +0000
Message-ID: <65314.c518310387@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-518310387
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more end-user friendly, the internal setting could be a list, `system.modulesRequiringState`, and modules requiring state append to it. This would allow printing "The modules xxx, yyy and zzz require stateVersion to be set`. An empty list would mean nothing requires a stateful version to be set...

* * *

Though, this is all well, but with this coming update, most, if not all, systems will require stateVersion to be set because of how it ends up being used for systemd-timesyncd. (#64922) So, in a way, it's now *de facto* required. Unless a solution is figured out before the 19.09 fork/release, to handle the issue in another way.

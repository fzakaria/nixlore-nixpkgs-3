From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable and 16.09 Release Channel Not Updating
Date: Mon, 19 Dec 2016 12:03:32 +0000
Message-ID: <21145.c267948485@nixpkgs.nixlore.dev>
In-Reply-To: <21145@nixpkgs.nixlore.dev>
References: <21145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21145#issuecomment-267948485
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related to parted build failures on Hydra now: http://hydra.nixos.org/build/45093914

When I build parted on my own box it succeeds because it skips all the device-mapper tests, due to not being run is uid 0.

On Hydra it tries to run them as it is "root" but they fail.

(See also #21281)

From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix #21745, preserve container connectivity when the bridge changes
Date: Tue, 21 Feb 2017 08:19:08 +0000
Message-ID: <22850.c281274571@nixpkgs.nixlore.dev>
In-Reply-To: <22850@nixpkgs.nixlore.dev>
References: <22850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22850#issuecomment-281274571
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on the approach. I think something along these lines is the only viable solution.

@volth I also did not test it yet, but the code definitely fixes your first issue. Regarding the second, I'm not sure if the unit will be restarted or reloaded in that case.

We could also move @kampfschlaefer's code from reload to postStop and save all interfaces not part of the previous nixos config. When the unit is started again, those interfaces should be added along with the configured ones.

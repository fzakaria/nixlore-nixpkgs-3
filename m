From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: init at 0.12.0
Date: Wed, 13 Jan 2016 17:56:07 +0000
Message-ID: <12301.c171379421@nixpkgs.nixlore.dev>
In-Reply-To: <12301@nixpkgs.nixlore.dev>
References: <12301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12301#issuecomment-171379421
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the uid to 223, and fixed a build error concerning pydenticon missing mock (caught that by enabling chroot builds).

Now I'm having a small problem. The sha256 returned by fetchgit seems to have changed from under my feets, even though the tag still points to the same commit. Any idea how this could happen ? https://github.com/roblabla/nixpkgs/blob/feature-initMatrixSynapse/pkgs/servers/matrix-synapse/default.nix#L17-L21

Yesterday : 29f3d95c0a5a0c902a1c37357dea1a9150d3177d17f1045e27a9d01692816af9
Today : 54ffa04166660fe59f475db04cfccc635fa299f5867312db7982229a6fe2f9f0

Is the reason it breaks because I'm using tag refs instead of a real commit hash ?

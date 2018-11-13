From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable PIE hardening in more places
Date: Tue, 13 Nov 2018 16:20:46 +0000
Message-ID: <50295.c438330341@nixpkgs.nixlore.dev>
In-Reply-To: <50295@nixpkgs.nixlore.dev>
References: <50295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50295#issuecomment-438330341
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work in many places. You will frequently get something along the lines of ```ld: -r and -pie may not be used together```. Some packages will explicitly pass ```-nopie``` when they absolutely need to link relocatably. These packages that I put here don't have it though.

More info: https://wiki.ubuntu.com/SecurityTeam/PIE

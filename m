From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document design behind `/run/opengl-driver`
Date: Sat, 03 Sep 2016 09:53:14 +0000
Message-ID: <6802.c244537688@nixpkgs.nixlore.dev>
In-Reply-To: <6802@nixpkgs.nixlore.dev>
References: <6802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6802#issuecomment-244537688
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For more context, I managed to solve the issue I was having: an old version of chrome (51) was still installed in root’s profile. Removing that version and instead installing chrome system-wide (via `/etc/nixos/configuration.nix`) solved the issue.

However, this behavior violates one of the assumptions I had about NixOS: I assumed that software, once installed, will keep working. This is clearly not the case if chrome breaks when I install a newer version of the mesa drivers.

So, let’s try to approach this issue from another angle: could we change the behavior so that we don’t run the risk of breaking installed software?

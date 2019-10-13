From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Sun, 13 Oct 2019 00:17:17 +0000
Message-ID: <70357.c541372671@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541372671
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, looks there's an issue with the interaction between `plymouth` and the new `display-manager` conflicts with `plymouth-quit` from #70434. I'm at least able to reproduce session crashing using `/run/current-system/bin/switch-configuration test` with plymouth enabled.

Tried some stuff (eg. updated to plymouth git master, which fedora is on), but to no avail. We might need to drop the conflict. Don't think we actually make use of it properly. It's probably there to handle fading plymouth reliably (eg. it would look bad if plymouth dies in the middle of fading). But we don't support any fading, and plymouth is pretty buggy all over.

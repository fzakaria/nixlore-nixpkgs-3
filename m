From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support sudo + --target-host
Date: Wed, 23 Oct 2019 06:52:26 +0000
Message-ID: <71143.c545296919@nixpkgs.nixlore.dev>
In-Reply-To: <71143@nixpkgs.nixlore.dev>
References: <71143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71143#issuecomment-545296919
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did it because of simplicity. But I agree there are use cases for local sudo != remote sudo.

I initially wanted to have a flag like --nixos-rebuild-path="sudo nixos-rebuild" (this matches rsync and borg), but nixos-rebuild doesn't call _itself_ on the remote side, it calls nix-build, nix-env etc.

How about --use-sudo=0/1 that is only accepted when --target-host is set?

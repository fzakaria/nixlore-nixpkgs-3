From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire (nixos): add socket activation support
Date: Fri, 06 Jul 2018 06:50:01 +0000
Message-ID: <43097.c402943324@nixpkgs.nixlore.dev>
In-Reply-To: <43097@nixpkgs.nixlore.dev>
References: <43097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43097#issuecomment-402943324
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that socket activation was working by default when package was added to `systemd.packages`. If `systemd.user.sockets.pipewire.wantedBy = [ "sockets.target" ];` is necessary, let's merge it.

Though, maybe it would be nice to create some sort of abstraction (e.g. `systemd.services.pipewire.socketActivatable = true`). Also what is the point of disabling socket activation, why would anyone want that?

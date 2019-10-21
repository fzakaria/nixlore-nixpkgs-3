From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 21 Oct 2019 15:16:39 +0000
Message-ID: <68608.c544562949@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-544562949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FelschR unfortunately, desktop apps often depend on many systemd/D-Bus services, and since those environments only supports a single namespace, it would conflict with your running system (unless you used some kind of ultra-minimal configuration). For that reason there is no supported way to run GNOME 3.34 on 19.09.

I suggest you switch your whole system to `nixos-unstable`, despite the name it is quite stable, since we require tests to pass before bumping the channel.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build` fails as user because of fail in tempdir()
Date: Sat, 28 Oct 2017 10:54:30 +0000
Message-ID: <29234.c340181977@nixpkgs.nixlore.dev>
In-Reply-To: <29234@nixpkgs.nixlore.dev>
References: <29234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29234#issuecomment-340181977
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem with mosh and `systemd-logind`. Once mosh has established the mosh connection, it forks itself and exits the ssh session. When the ssh session is exited your logind session goes away, which also removes `/run/user/<uid>/`.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 22 Jun 2020 05:09:16 +0000
Message-ID: <88767.c647280609@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-647280609
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a interesting systemd service for phosh https://source.puri.sm/Librem5/phosh/-/blob/master/debian/phosh.service

Are we just going to rely on gnome-session being in PATH  https://source.puri.sm/Librem5/phosh/-/blob/master/data/phosh.in#L34? Shouldn't we hardcode that too? Ideally, this could be done with meson configure_file.

Another thing, and this is just a suggestion, I'm noticing a lot of the Librem releated things are being grouped into `misc`.
Perhaps we could just have a directory for all these packages?

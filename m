From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATK gobject introspection broken on macOS
Date: Wed, 16 May 2018 22:16:01 +0000
Message-ID: <40599.c389683223@nixpkgs.nixlore.dev>
In-Reply-To: <40599@nixpkgs.nixlore.dev>
References: <40599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40599#issuecomment-389683223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is a meson bug, the same one that requires us to use `fixDarwinDylibNames`. I guess that `gobject-introspection` uses `install_name` but the setup hook did not fire yet. If it is the case, the only reasonable fix would be meson producing a correct `install_name`.

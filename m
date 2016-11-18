From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xwayland: symlink causes nixos-rebuild to fail
Date: Fri, 18 Nov 2016 21:33:16 +0000
Message-ID: <20235.c261647539@nixpkgs.nixlore.dev>
In-Reply-To: <20235@nixpkgs.nixlore.dev>
References: <20235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20235#issuecomment-261647539
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found some more info on the problem

the issue, is that both wayland and xorg have the same "fix" for packages wanting to write to the store, at the same place

/nix/store/dd65ni8yzibvq2aj5jdylnv557i3hcd1-xwayland-1.18.4/share/X11/xkb/compiled and /nix/store/v82zrx8dnm5j8lq4a2fc5g0rcx2jx04k-xorg-server-1.18.4/share/X11/xkb/compiled are "conflicting"

so buildEnv tries to cd into both, find every file within, and then create a compiled directory with symlinks to merge the 2
except, both versions of compiled are symlinks to /var/tmp

in this case, there is no need to merge the contents of "compiled" since its 2 identical symlinks that are conflicting, so id say buildEnv should be patched

and i have a simple testcase: https://gist.github.com/cleverca22/29297ea8706f9346ef2c46178814eb80

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect still broken in virt-viewer
Date: Fri, 27 Apr 2018 12:18:46 +0000
Message-ID: <39596.c384953406@nixpkgs.nixlore.dev>
In-Reply-To: <39596@nixpkgs.nixlore.dev>
References: <39596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39596#issuecomment-384953406
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the dependency is there, that is why you see an error message from polkit saying the action is not allowed – you just need to enable the polkit policy, as you would with suid wrapper. You can do that by adding the polkit file to the `/var/run/current-system/sw/share/polkit-1/actions`, which is co-incidentally a side-effect of adding `spice-gtk` to `environment.systemPackages`. We could create `services.polkit.enabledActions` as an alias of `environment.systemPackages` if you would like more semantically correct option.

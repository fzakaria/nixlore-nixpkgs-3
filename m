From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rygel fails to build
Date: Thu, 18 Apr 2019 09:10:18 +0000
Message-ID: <59815.c484419569@nixpkgs.nixlore.dev>
In-Reply-To: <59815@nixpkgs.nixlore.dev>
References: <59815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59815#issuecomment-484419569
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the api docs have references to [`gupnp-1.0`](https://gitlab.gnome.org/GNOME/rygel/blob/master/doc/reference/librygel-core/meson.build#L11).

So we could drop `api_docs=true` or just  patch to `gupnp-1.2`.

Needs an installation sysconfidir patch as well.
```
PermissionError: [Errno 13] Permission denied: '/etc/rygel.conf'
```

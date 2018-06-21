From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch gobjectIntrospection to use GI_GIR_PATH
Date: Thu, 21 Jun 2018 15:32:16 +0000
Message-ID: <32790.c399145770@nixpkgs.nixlore.dev>
In-Reply-To: <32790@nixpkgs.nixlore.dev>
References: <32790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32790#issuecomment-399145770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for now we could patch the condition

https://github.com/NixOS/nixpkgs/blob/3813d5dcec27eeb85fd300a18e5342a7e4bf7af3/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L8

to check for `share/gir-1.0`. This should relieve the closures slightly.

Though just as with the full-blown `GI_GIR_PATH` solutions, we will have to check the packages thoroughly, since some packages might unknowingly rely on this.

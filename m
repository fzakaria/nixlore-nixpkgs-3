From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ring-gtk: cmake can't find libebook from evolution-data-server-3.20.5
Date: Sun, 14 Apr 2019 19:59:31 +0000
Message-ID: <22188.c483051824@nixpkgs.nixlore.dev>
In-Reply-To: <22188@nixpkgs.nixlore.dev>
References: <22188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22188#issuecomment-483051824
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for that @jtojnar, really appreciate it :)

I was able to get all the libraries found by reading the original `pc` files in `evolution-data-sync` project.
I also found that running `pkg-config --print-requires <library-name>` prints all the needed packages - it was a matter of following this recursively and listing all.

p.s. my final list - hope this helps other people looking
```
buildInputs = [ libgee json-glib gnome3.evolution-data-server gnome3.evolution gtk3 webkitgtk glib libsecret libsoup];
nativeBuildInputs = [ meson ninja vala pkg-config ];
```

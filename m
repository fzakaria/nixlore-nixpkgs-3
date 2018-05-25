From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp failed to build on macOS High Sierra
Date: Fri, 25 May 2018 05:41:48 +0000
Message-ID: <41071.c391947493@nixpkgs.nixlore.dev>
In-Reply-To: <41071@nixpkgs.nixlore.dev>
References: <41071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41071#issuecomment-391947493
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why it is failing. The backend is somehow not getting detected despite the GIO_EXTRA_MODULES being set correctly. Here is my test program:
```
#include <gio/gio.h>

int main() {
  setenv("GIO_EXTRA_MODULES", "/nix/store/q8xbkrz0z7airmkd68dghnmfb92xjvyq-glib-networking-2.56.0/lib/gio/modules", 1);
  return !g_tls_backend_supports_tls (g_tls_backend_get_default ());
}

// Local Variables:
// compile-command: "nix-shell -p glib glib-networking pkgconfig --run 'cc test.c $(pkg-config --cflags --libs gio-unix-2.0) && ./a.out'"
// End:
```

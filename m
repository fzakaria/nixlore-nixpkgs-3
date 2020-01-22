From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: printing broken in recent versions of nixos-unstable
Date: Wed, 22 Jan 2020 16:27:41 +0000
Message-ID: <78306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78306
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to `nixos-unstable` @  100012e55bc, `cups` can no longer print. I have erased all state and re-configured the printer, but the error remains the same:

~~~
Jan 22 17:20:33 peti cupsd[637]: Listening to 127.0.0.1:631 on fd 6...
Jan 22 17:20:33 peti cupsd[637]: Listening to /run/cups/cups.sock on fd 7...
Jan 22 17:20:33 peti cupsd[637]: Resuming new connection processing...
Jan 22 17:20:33 peti cupsd[637]: Started filter /nix/store/8zb0qi5hnjckd9db7rdd2r2c3gyjd56c-cups-progs/lib/cups/filter/bannertopdf (PID 662)
Jan 22 17:20:33 peti cupsd[637]: Started filter /nix/store/8zb0qi5hnjckd9db7rdd2r2c3gyjd56c-cups-progs/lib/cups/filter/pdftopdf (PID 663)
Jan 22 17:20:33 peti cupsd[637]: Started filter /nix/store/8zb0qi5hnjckd9db7rdd2r2c3gyjd56c-cups-progs/lib/cups/filter/gstoraster (PID 664)
Jan 22 17:20:33 peti cupsd[637]: Started filter /nix/store/8zb0qi5hnjckd9db7rdd2r2c3gyjd56c-cups-progs/lib/cups/filter/rastertohp (PID 668)
Jan 22 17:20:33 peti cupsd[637]: Started backend /nix/store/8zb0qi5hnjckd9db7rdd2r2c3gyjd56c-cups-progs/lib/cups/backend/ipp (PID 669)
Jan 22 17:20:48 peti cupsd[637]: [Client 1] Started "/nix/store/8zb0qi5hnjckd9db7rdd2r2c3gyjd56c-cups-progs/lib/cups/cgi-bin/printers.cgi" (pid=712, file=12)
Jan 22 17:20:48 peti cupsd[637]: [CGI] Saw EOF, expected ':'!
Jan 22 17:20:48 peti cupsd[637]: [CGI] Saw EOF, expected '}'!
Jan 22 17:20:48 peti cupsd[637]: [CGI] Saw EOF, expected '}'!
Jan 22 17:20:48 peti cupsd[637]: [CGI] Saw EOF, expected '}'!
~~~

These messages repeat every 10 seconds. I also see errors like 

~~~
Jan 22 17:19:47 peti cupsd[25383]: Can\'t create temporary file
Jan 22 17:19:47 peti cupsd[25383]: Hint: Try setting the LogLevel to "debug" to find out more.
Jan 22 17:19:47 peti cupsd[25383]: Hint: Try setting the LogLevel to "debug" to find out more.
Jan 22 17:19:47 peti cupsd[25383]: No pages were found.
Jan 22 17:19:47 peti cupsd[25383]: Hint: Try setting the LogLevel to "debug" to find out more.
~~~

every now and then. 

I could print just fine for the better part of the last 2 years or so.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78306

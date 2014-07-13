From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] finalterm: New package
Date: Sun, 13 Jul 2014 22:13:07 +0000
Message-ID: <3263.c48853343@nixpkgs.nixlore.dev>
In-Reply-To: <3263@nixpkgs.nixlore.dev>
References: <3263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3263#issuecomment-48853343
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so the problem was that I specified an explicit `configurePhase`, overriding the `configurePhase` that the [cmake setup-hook registers](https://github.com/NixOS/nixpkgs/blob/3314be6b73f773df1a14f6c81b8076f0bfaf0852/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L51), which meant that the `-DCMAKE_SKIP_BUILD_RPATH=ON` flag was never passed to cmake.

`finalterm` now runs, but it's currently broken. Here's the output from the terminal from which finalterm was launched:

```
** (.finalterm-wrapped:5362): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
libGL error: failed to load driver: vboxvideo
libGL error: Try again with LIBGL_DEBUG=verbose for more details.
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.

(.finalterm-wrapped:5362): GLib-CRITICAL **: g_io_channel_write_chars: assertion 'channel->is_writeable' failed
```

The shell prompt never appears, and attempting to type results in those "Glib-CRITICAL" messages.

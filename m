From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kitty` complains about missing EGL under Wayland
Date: Mon, 27 May 2019 13:06:02 +0000
Message-ID: <61470.c496206592@nixpkgs.nixlore.dev>
In-Reply-To: <61470@nixpkgs.nixlore.dev>
References: <61470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61470#issuecomment-496206592
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Kitty uses its own copy of glfw, which dynamically loads `libEGL.so.1`, which cannot be found. With the following change to the derivation, the error goes away and Kitty runs with the Wayland backend. Though, window controls are missing in GNOME and attempting to resize or drag the window causes a lot of flickering.

https://gist.github.com/danieldk/aff114edfaa6673271ca7e6646066f7a

Any chance you are using something else than GNOME?

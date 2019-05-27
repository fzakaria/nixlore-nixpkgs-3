From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kitty` complains about missing EGL under Wayland
Date: Mon, 27 May 2019 06:08:19 +0000
Message-ID: <61470.c496089900@nixpkgs.nixlore.dev>
In-Reply-To: <61470@nixpkgs.nixlore.dev>
References: <61470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61470#issuecomment-496089900
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the problem: Kitty 0.14.0 has switched to the Wayland backend by default on Wayland. Setting

~~~
export KITTY_DISABLE_WAYLAND=1
~~~

makes Kitty work again. So, this is a different problem than that described in this issue.

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference between wrapped and unwrapped packages? (Firefox e.g.)
Date: Thu, 24 Aug 2017 12:34:07 +0000
Message-ID: <27164.c324621969@nixpkgs.nixlore.dev>
In-Reply-To: <27164@nixpkgs.nixlore.dev>
References: <27164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27164#issuecomment-324621969
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox-*-unwrapped` is just a pure firefox browser.

Wrapper adds a desktop icon. Also it can add an Adobe Flash plugin and
many other codecs and gstreamer plugins (including `gst-plugins-bad` and
`-ugly` which is probably bad for security) if you ask for them with
options.

$ nix-instantiate --eval --strict -A "firefox.meta.description"
"A web browser built from Firefox source tree (with plugins: )"

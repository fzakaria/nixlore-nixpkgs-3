From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.35.0 -> 0.39.0
Date: Fri, 10 Mar 2017 21:34:04 +0000
Message-ID: <23725.c285790769@nixpkgs.nixlore.dev>
In-Reply-To: <23725@nixpkgs.nixlore.dev>
References: <23725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23725#issuecomment-285790769
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is an issue in libhttpseverywhere/default.nix

    meson.py --prefix "$out" ..

First "meson.py" needs to be changed to "meson". After that I see that meson-0.39.0 does not let you use absolute paths. How can we get a relative path from $out?

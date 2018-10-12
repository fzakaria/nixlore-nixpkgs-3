From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput binaries are non-functional (missing python/evdev?)
Date: Fri, 12 Oct 2018 05:17:11 +0000
Message-ID: <48252.c429206956@nixpkgs.nixlore.dev>
In-Reply-To: <48252@nixpkgs.nixlore.dev>
References: <48252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48252#issuecomment-429206956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we need to use `python3.withPackages (pkgs: with pkgs; [ evdev ])`. It will not work well until https://github.com/NixOS/nixpkgs/pull/46020 is merged though, since meson propagates python which will take precedence.

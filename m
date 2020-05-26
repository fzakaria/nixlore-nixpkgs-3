From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa fails to (cross-)compile
Date: Tue, 26 May 2020 19:12:46 +0000
Message-ID: <88961.c634222022@nixpkgs.nixlore.dev>
In-Reply-To: <88961@nixpkgs.nixlore.dev>
References: <88961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88961#issuecomment-634222022
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `meson` is expecting `PKG_CONFIG_PATH_FOR_BUILD` to be set when looking for wayland-scanner, but the variable is not set.

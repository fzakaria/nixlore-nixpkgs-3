From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp failed to build on macOS High Sierra
Date: Thu, 14 Jun 2018 15:16:46 +0000
Message-ID: <41071.c397332853@nixpkgs.nixlore.dev>
In-Reply-To: <41071@nixpkgs.nixlore.dev>
References: <41071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41071#issuecomment-397332853
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible issue is that the modules in `${glib-networking}/lib/gio/modules` have `.dylib` extension, while glib expects `.so` according to https://github.com/NixOS/nixpkgs/pull/41559

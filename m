From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Sat, 04 Nov 2017 08:40:28 +0000
Message-ID: <31075.c341881134@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-341881134
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 I think your problem is an instance of https://github.com/NixOS/nixpkgs/issues/9415. Not sure how to mitigate that for non-NixOS in a fair way, the best I could come up with now is `nix-build -A mesa_drivers -o /run/opengl-driver; nix-build -A pkgsi686Linux.mesa_drivers -o /run/opengl-driver-32`.

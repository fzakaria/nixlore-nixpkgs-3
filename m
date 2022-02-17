From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Thu, 17 Feb 2022 19:19:03 +0000
Message-ID: <80936.c1043325890@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1043325890
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvidia package doesn't contain a `lib/dri/swrast_dri.so failed`, the only way I can think of handling this would be to add mesa to `hardware.opengl.extraPackages`, so that you inherit some of the missing directories like `/lib/dri`

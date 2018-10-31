From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi won't work with intel hd graphics
Date: Wed, 31 Oct 2018 00:22:21 +0000
Message-ID: <48807.c434517875@nixpkgs.nixlore.dev>
In-Reply-To: <48807@nixpkgs.nixlore.dev>
References: <48807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48807#issuecomment-434517875
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok found the problem myself, just wondered which version I am using, or better said I looked up what the current version of chromium is and its 69 but I was using 61 despite having a current stable version.

Then because I had similar problems before with other programs I knew what's the problem I had a chromium version installed over nix-env and that shadowed the system version, and because it was not updated of course the gpu stuff got not started correctly.

So this bug can be closed except the "need documentation" part from the beginning.

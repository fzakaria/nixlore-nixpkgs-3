From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Mon, 18 Jul 2016 10:33:17 +0000
Message-ID: <16983.c233295478@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233295478
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz NixOS builds and installs a manual for itself by default on a system. See `services.nixosManual.enable`. This option is enabled by default, and if we don't disable it in test configurations for installer tests, the installer attempts to build it for the test installation, too.

P.S.: but I still don't have any idea what has changed now so that the test is broken. Bisect is still not finished ~_~

From: "arnarg" <arnarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aerc puts store references into the default config
Date: Wed, 11 Sep 2019 11:17:47 +0000
Message-ID: <63499.c530335980@nixpkgs.nixlore.dev>
In-Reply-To: <63499@nixpkgs.nixlore.dev>
References: <63499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63499#issuecomment-530335980
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `$out/share/aerc/filters` is put in `PATH` for aerc so in the case for text/html you can simply do `text/html=html` (in your `~/.config/aerc/aerc.conf`): https://github.com/NixOS/nixpkgs/blob/8d1510abfb592339e13ce8f6db6f29c1f8b72924/pkgs/applications/networking/mailreaders/aerc/default.nix#L41-L42

But as for `subject,~^\[PATCH` and `text/*` the default config now uses `awk -f /nix/store/.../share/aerc/filters/[hldiff,plaintext]` respecively which will need a different solution.

EDIT: I just saw you are the maintainer, so you probably already knew all this.
The latter two filters can maybe be wrapped in bash scipts that can be executed from path, like in the case of `text/html`.

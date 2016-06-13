From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap g apps hook
Date: Mon, 13 Jun 2016 08:34:59 +0000
Message-ID: <16196.c225519599@nixpkgs.nixlore.dev>
In-Reply-To: <16196@nixpkgs.nixlore.dev>
References: <16196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16196#issuecomment-225519599
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the travis output, `gnome-bluetooth` fails to build:

```
installing
install flags: install    gsettingsschemadir=/nix/store/10s8hrw09y02sq0r9rmlskggn8nfqib2-gnome-bluetooth-3.18.2/share/gsettings-schemas/gnome-bluetooth-3.18.2/glib-2.0/schemas/
make: *** No rule to make target 'install'.  Stop.
builder for ‘/nix/store/brpvjc86wsqwg417a3y0jdrif7v67xr7-gnome-bluetooth-3.18.2.drv’ failed with exit code 2
```

Perhaps it's better to avoid `wrapGAppsHook` in gnome-bluetooth for now.

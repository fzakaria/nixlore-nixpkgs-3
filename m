From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: fix Wayland app_id by setting sys.argv[0]
Date: Sat, 19 Dec 2026 21:54:31 +0000
Message-ID: <604805.c7875379192@nixpkgs.nixlore.dev>
In-Reply-To: <604805@nixpkgs.nixlore.dev>
References: <604805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604805#issuecomment-7875379192
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally: Please change your title. It's misleading. You're suggesting, you're doing something with `app_id` but, what you're really doing is fixing the `virt-manager` package. It should be something like:
> 
> virt-manager: fixed imports

Wouldn't that be a bit vague ? We aren't changing any imports. `import sys` is already in the generated `$out/bin/virt-manager` script and is just the anchor line to insert `sys.argv[0] = "virt-manager"` right after it !

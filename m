From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sun, 03 Apr 2016 09:49:33 +0000
Message-ID: <14417.c204927408@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-204927408
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `gtk-query-immodules-*` doesn't access anything but GTK_PATH then you can run it in a _package_. Then link results from the package into `/etc`. I have used this approach for example [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix#L135).

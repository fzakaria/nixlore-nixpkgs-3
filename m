From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Tue, 08 May 2018 20:09:51 +0000
Message-ID: <25892.c387526948@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-387526948
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, things are much more complicated when one adds Wayland to the equation.

* Wayland doesn't expose DPI information at all and instead uses scaling factors. They also don't support floating factors [1];
* Scaling factors can be set by window managers; they also can vary between monitors [2];
* I didn't find any way for set a DPI value across Wayland. Notice that setting DPI in fontconfig would still be a different thing (fonts-only DPI vs GUI DPI).

I'm not sure how to deal with this one. Perhaps using constant fonts DPI _can_ be useful for Wayland and perhaps it only makes things worse (I'm not sure how would that work with GUI scaling factors, especially per-monitor ones).

1: https://www.phoronix.com/forums/forum/linux-graphics-x-org-drivers/wayland-display-server/952307-better-kwin-wayland-hidpi-support-still-baking?p=952415#post952415
2: https://askubuntu.com/questions/875832/how-to-set-per-monitor-scaling-on-wayland

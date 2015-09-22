From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Tue, 22 Sep 2015 08:05:17 +0000
Message-ID: <9993.c142207602@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-142207602
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does cause problems on my Fedora system if I do not remove libglx.so and symlink it to the ati supplied one. Especially applications which are looking specifically for libglx.so and expect it to be in /lib/xorg/modules/extensions/. The ati supplied libglx.so is very different to the libglx.so supplied by the xserver and the libglx.so supplied with the xserver will not work if an application tries to use it with firegl.
I have seen it cause issues. I think it was playonlinux which exposed this issue to me on Fedora.

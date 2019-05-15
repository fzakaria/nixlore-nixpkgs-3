From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio module broken on aarch64
Date: Wed, 15 May 2019 23:51:28 +0000
Message-ID: <61571.c492864926@nixpkgs.nixlore.dev>
In-Reply-To: <61571@nixpkgs.nixlore.dev>
References: <61571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61571#issuecomment-492864926
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for a quick fix:
```
  nixpkgs.overlays = [
    (self: super: {
      alsaPlugins = super.alsaPlugins.override {
        libjack2 = null;
      };
    })
  ];
```
Not a lot of packages depend on alsaPlugins, so it will not recompile your entire system.

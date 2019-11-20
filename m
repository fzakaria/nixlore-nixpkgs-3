From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pavucontrol, waybar: Use system style
Date: Wed, 20 Nov 2019 23:50:53 +0000
Message-ID: <73548.c556553504@nixpkgs.nixlore.dev>
In-Reply-To: <73548@nixpkgs.nixlore.dev>
References: <73548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73548#issuecomment-556553504
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you describe the system you are running (DE/WM/possibly a config)? I do not understand why should this be necessary if you already have an icon theme installed – GTK picks up themes from `XDG_DATA_DIRS`, so when you have an icon theme in `environment.systemPackages`, it should find it.

**Edit:** never mind, I guess it is `GDK_PIXBUF_MODULE_FILE` variable the hook sets to include librsvg module.

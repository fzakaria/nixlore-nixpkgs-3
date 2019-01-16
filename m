From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build xdg-desktop-portal-kde on unstable
Date: Wed, 16 Jan 2019 10:12:17 +0000
Message-ID: <54002.c454724504@nixpkgs.nixlore.dev>
In-Reply-To: <54002@nixpkgs.nixlore.dev>
References: <54002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54002#issuecomment-454724504
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken by last staging-next merge which updated both `qt` and `cups`: https://hydra.nixos.org/job/nixpkgs/trunk/xdg-desktop-portal-kde.x86_64-linux

It's missing `cups` dependency, adding it to buildInputs fixed the build, though not sure if that's actually the correct thing to do here. cc @bkchr

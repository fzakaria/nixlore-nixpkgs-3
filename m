From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify segfaults because of gdk-pixbuf
Date: Fri, 01 Feb 2019 14:01:13 +0000
Message-ID: <55048.c459731614@nixpkgs.nixlore.dev>
In-Reply-To: <55048@nixpkgs.nixlore.dev>
References: <55048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55048#issuecomment-459731614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the same issue https://github.com/NixOS/nixpkgs/issues/54278. There has been some change in gdk-pixbuf loaders ABI, resulting in crashes when it picks up loader from the environment built for older gdk-pixbuf.

You can avoid it by adding `wrapGAppsHook` to the package’s `nativeBuildInputs`, which will set the path to loaders correctly.

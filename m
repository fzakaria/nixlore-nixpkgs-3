From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Thu, 26 May 2016 11:23:09 +0000
Message-ID: <15556.c221845173@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-221845173
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it has something to do with the rpath being set to the qt build tmp folder, containing symlinks, instead of the actual place the qt libs are in the nix store.

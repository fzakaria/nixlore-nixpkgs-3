From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME characters not launcable via GNOME shell
Date: Fri, 02 Feb 2018 00:23:05 +0000
Message-ID: <31168.c362446447@nixpkgs.nixlore.dev>
In-Reply-To: <31168@nixpkgs.nixlore.dev>
References: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-362446447
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the property is defined in cpp code:  https://github.com/GNOME/gjs/blob/9339f85d8b7430c4a9409efa5ff06ee71c3c3dc1/modules/system.cpp#L204

Program name originates from here: https://github.com/GNOME/gjs/blob/342a3240eb1eae5c20b7727fc8fe57952cb00c40/gjs/console.cpp#L260-L292

I could try and add a nix-specific patch to do a find/replace of `.{}-wrapped`.  That might be a good spot to fix it.

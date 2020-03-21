From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: enable multimedia support by default
Date: Sat, 21 Mar 2020 00:18:00 +0000
Message-ID: <82807.c601962945@nixpkgs.nixlore.dev>
In-Reply-To: <82807@nixpkgs.nixlore.dev>
References: <82807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82807#issuecomment-601962945
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this version has a bug. When the Tor Browser starts, some add-ons might be disabled, including NoScript. To replicate: set the security level to "Safest" (which disables Javascript) then check https://enable-javascript.com/ which says whether Javascript is enabled. 
Try this with both the version before and after enabling multimedia.
This needs to be investigated before merging. It might even be a problem upstream.

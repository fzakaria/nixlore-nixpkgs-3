From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Sat, 28 May 2016 20:14:17 +0000
Message-ID: <15556.c222327644@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-222327644
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I have right now is that the tmp.hash/lib qt build folder has only .la and .prl files when it worked, and after that commit that folder (which ends up in the beggining of qbittorrent's rpath) actually includes the .so files, meaning qbittorrent gets linked to it.

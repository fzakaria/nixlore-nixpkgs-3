From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X (display-manager.service) fails to start
Date: Wed, 17 Apr 2019 20:50:02 +0000
Message-ID: <58678.c484256055@nixpkgs.nixlore.dev>
In-Reply-To: <58678@nixpkgs.nixlore.dev>
References: <58678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58678#issuecomment-484256055
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found what broke it: #55583.

Fixed by re-adding `"intel"` to `services.xserver.videoDrivers`

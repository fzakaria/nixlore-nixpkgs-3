From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The result of (nixos-install && nixos-enter) lacks the /tmp directory
Date: Thu, 03 Nov 2022 22:36:05 +0000
Message-ID: <39140.c1302756185@nixpkgs.nixlore.dev>
In-Reply-To: <39140@nixpkgs.nixlore.dev>
References: <39140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39140#issuecomment-1302756185
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding my previous comment, I have confirmed that systemd-tmpfiles is indeed not in the PATH and one should not assume that it would be there. That is because the dependency of nixos-enter on systemd hasn't been declared in [`tools.nix`](https://github.com/Mikilio/nixpkgs/blob/e0b861b3275ded7f7ae91386c2b39787478b56ec/nixos/modules/installer/tools/tools.nix#L64-L68) where it should be. The fix should be easy, so I will submit a pull request.

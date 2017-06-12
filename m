From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Mon, 12 Jun 2017 14:30:39 +0000
Message-ID: <26520.c307806829@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-307806829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `CPUWeight` is enabled for one service, it will be enabled for all other services as well. This would mean that enabling this in nix-daemon will basically enable it for everyone globally. At the moment CPU controller support is not possible without out-of-tree patches according to this document: https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html#CPU

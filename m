From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Mon, 01 May 2017 09:57:01 +0000
Message-ID: <25311.c298313392@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-298313392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency was added to atd as a result of the transformation from upstart to systemd: https://github.com/peterhoeg/nixpkgs/commit/88292fdf09960e9cb8e3c063a6b95ac4284222ec#diff-8b2f21139e43cda61f9c03ea3f65d9f4L72

However I think jobs relying on hardware initialization should add this dependency on its own.

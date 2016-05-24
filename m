From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Tue, 24 May 2016 22:46:28 +0000
Message-ID: <14634.c221424660@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-221424660
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh should we just patch tornado in [ioloop.py](https://github.com/tornadoweb/tornado/blob/v4.2.1/tornado/ioloop.py#L237) and select epoll on linux and kqueue on bsd?

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds started failing on Hydra's new hash-named x86 machines
Date: Sun, 07 Jul 2019 10:41:16 +0000
Message-ID: <64126.c508989186@nixpkgs.nixlore.dev>
In-Reply-To: <64126@nixpkgs.nixlore.dev>
References: <64126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64126#issuecomment-508989186
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much would you bet `unionfs` is the problem? :)

These machines are spot and transient, so they never fully "install". In the x86 case I accidentally left the `/` mount as a unionfs of the netboot image and a mount point on disk. I've killed these problematic x86 machines until I can fix this by moving the netboot'd / on to the actual disk to avoid unionfs problems.

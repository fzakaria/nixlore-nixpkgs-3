From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH X forwarding broken
Date: Wed, 05 Oct 2016 12:13:53 +0000
Message-ID: <19246.c251657243@nixpkgs.nixlore.dev>
In-Reply-To: <19246@nixpkgs.nixlore.dev>
References: <19246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19246#issuecomment-251657243
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CharlesHD That `mkDefault` line is fairly new: https://github.com/NixOS/nixpkgs/commit/f3c32cb2c1344c9a831bb9e4f47c1b20527dbe0b

but even before that change, the assertion should not fail with `services.xserver.enable = true;` or `programs.ssh.setXAuthLocation = true;`

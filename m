From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Mon, 06 Sep 2021 02:22:53 +0000
Message-ID: <3192.c913290992@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-913290992
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's certainly related. To phrase the issue in terms of that work, this is making sure that all the persistent state is stored in /var instead of /etc. So based on the example in the README it looks like `/etc/NetworkManager/system-connections`, `/etc/machine-id`, and `/etc/nix/id_rsa` should all be symlinks to /var.

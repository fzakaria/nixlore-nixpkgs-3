From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rssh: chroot() failed, 2: Operation not permitted
Date: Fri, 12 Oct 2018 12:47:20 +0000
Message-ID: <34654.c429313557@nixpkgs.nixlore.dev>
In-Reply-To: <34654@nixpkgs.nixlore.dev>
References: <34654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34654#issuecomment-429313557
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I packaged `rssh`, I [noted](https://github.com/NixOS/nixpkgs/blob/c4afb45af52ab976e2ee18fb1cf06531e0fd35e1/pkgs/shells/rssh/default.nix#L1-L2) that chroot support most likely would not work -- it's not something I'm using `rssh` for, so I didn't feel like putting in effort on that front.

More notably: openssh at least can `chroot` users itself. It appears you are using openssh in your example -- are you using a different ssh daemon for the actual use-case?

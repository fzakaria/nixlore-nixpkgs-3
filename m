From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot run stack setup on fresh install
Date: Sun, 24 Jan 2016 13:14:37 +0000
Message-ID: <12564.c174297130@nixpkgs.nixlore.dev>
In-Reply-To: <12564@nixpkgs.nixlore.dev>
References: <12564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12564#issuecomment-174297130
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stack setup` does not work on NixOS, because `stack` doesn't know how to compiler properly on that system. Instead, use Nix to install the appropriate compiler and let `stack` use that one. You can also use the `stack --nix` option to simplify the procedure even further.

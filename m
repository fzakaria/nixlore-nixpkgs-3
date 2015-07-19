From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Sun, 19 Jul 2015 14:50:48 +0000
Message-ID: <8795.c122667556@nixpkgs.nixlore.dev>
In-Reply-To: <8795@nixpkgs.nixlore.dev>
References: <8795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8795#issuecomment-122667556
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because that `${baseNameOf ...}` is evaluated by nix before it is passed to the shell. (It's commented out in the shell, but by then nix has already evaluated it and passed the resulting string to the shell.)

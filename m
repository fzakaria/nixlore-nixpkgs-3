From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quicklisp-to-nix` fails on the `cffi` module
Date: Tue, 10 Sep 2019 09:49:54 +0000
Message-ID: <68384.c529861069@nixpkgs.nixlore.dev>
In-Reply-To: <68384@nixpkgs.nixlore.dev>
References: <68384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68384#issuecomment-529861069
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, there is a difference between the system name and the "project" name, so maybe quicklisp-to-nix-system-info should be modified to take an optional argument, the name of the system.
This is what Guix does: it automatically derives the name of the system from the "project" name, but it exposes a keyword to override it.

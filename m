From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel tries to recompile when building system from nix-shell
Date: Sat, 08 Dec 2018 10:37:16 +0000
Message-ID: <51681.c445449439@nixpkgs.nixlore.dev>
In-Reply-To: <51681@nixpkgs.nixlore.dev>
References: <51681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51681#issuecomment-445449439
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @teto @joachifm @yegortimoshenko 

`nix-shell` is for development and debugging of a package, and should therefore resemble the actual build as close as possible. Automatically bringing in additional dependencies when developing is perhaps not such a good idea. Can't  simply `-p` be used to bring in `pkgconfig` and `ncurses`?

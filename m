From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 09:16:17 +0000
Message-ID: <12353.c171224290@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-171224290
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-) To mitigate such cases in general, what about modifying `nix-env` to check if `foo.pname` and `foo.version` are available and use those instead of parsing `foo.name`? That won't help with running `nix-env` on paths directly, but it should still cover most real-life cases, IMHO. (We'll just have to make the attributes available in the problematic packages.)

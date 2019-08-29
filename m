From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Thu, 29 Aug 2019 13:25:55 +0000
Message-ID: <67636.c526183980@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-526183980
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped Well that would be cool to have a shared.* namespace in configuration .nix that user profiles can also access or something alike
the only solution i fond so far is to describe a file in /etc, put some nix in it
and then importing it in ~/.config/nixpkgs/overlays.nix, that works but i was kinda looking for a more elegant way to do that that might be builtin and if not add it.
Also since i use the same overlay file for system level and nix level i have to first define a scope in configuration before putting it in the file or it will fail to rebuild switch ^

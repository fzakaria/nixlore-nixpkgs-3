From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limusic: init at 1.5.0
Date: Thu, 24 Dec 2026 14:59:44 +0000
Message-ID: <602861.rc5047520425@nixpkgs.nixlore.dev>
In-Reply-To: <602861.patch.a795474225c9@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev> <602861.patch.a795474225c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861#discussion_r5047520425
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224145944.zAnvjYPf_k9ePpD4dnFEbH2EN0iauvhBKIZiGbmj9dI@z>

> diff --git a/pkgs/by-name/li/limusic/package.nix b/pkgs/by-name/li/limusic/package.nix

(blocking) Hmm.... no. You have to remove the `doCheck` line, because `doCheck = true; is the default` and then add a `disabledTests` parameter with all tests, which do not work. I have a real issue with accepting any untested or broken packages. I don't want to get into a long, drawn-out discussion about it either. I can tell you right now that you won't get away with just setting `doCheck = false`. However, I am open to being persuaded by other reviewers, provided they are also members of `nixpkgs`.

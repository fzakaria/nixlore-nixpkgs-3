From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Wed, 25 May 2016 20:46:47 +0000
Message-ID: <15596.c221702222@nixpkgs.nixlore.dev>
In-Reply-To: <15596@nixpkgs.nixlore.dev>
References: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596#issuecomment-221702222
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there no way to silence fish warnings? It is not because it produces warnings that it is right to do so. Setting env vars to nonexistent dirs is perfectly valid, and covers cases where the dirs are not yet mounted, or provisionned later.
In the case of `/home/fish/.nix-profile/sbin` for example, it makes sense to define the path even if not yet available, because a `nix-env -i` later during the execution of the system may install executables there.

I really think we should fix or work around fish here, not NixOS modules.

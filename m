From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Sun, 14 Jul 2019 21:32:54 +0000
Message-ID: <64319.c511237110@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-511237110
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little nervous about linking libraries over to cling in an ad-hoc way, since we might miss one that's only `dlopen`-ed in unusual circumstances. But if we think it's safe then cool!

I've been packaging Cling up into a bare-bones Docker container so I haven't been as worried about impure paths. But I think we can pass the `--sysroot` arg to Cling with an empty directory, and that should prevent it from looking for any impure paths. We might also want `-nostdinc++`, "Disable standard #include directories for the C++ standard library."

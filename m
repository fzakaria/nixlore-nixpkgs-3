From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: builds twice, because cache is not shared
Date: Tue, 17 Jul 2018 12:16:16 +0000
Message-ID: <43654.c405561569@nixpkgs.nixlore.dev>
In-Reply-To: <43654@nixpkgs.nixlore.dev>
References: <43654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43654#issuecomment-405561569
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the reason is that these two commands don’t share their build cache: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/default.nix#L114-L117

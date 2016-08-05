From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maia-icon-theme: init at 23235fa
Date: Fri, 05 Aug 2016 17:53:20 +0000
Message-ID: <17478.c237917913@nixpkgs.nixlore.dev>
In-Reply-To: <17478@nixpkgs.nixlore.dev>
References: <17478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17478#issuecomment-237917913
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mounium the likely explanation is that you have a path in your Store that matches the hash (maybe you used `nix-prefetch-url` to generate hash in the first place). In that case, Nix won't bother fetching the url. Beware that `fetchFromGitHub` computes the hash of the archive contents not the archive itself.

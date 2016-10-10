From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GOROOT missing bin/go
Date: Mon, 10 Oct 2016 06:47:57 +0000
Message-ID: <16387.c252546080@nixpkgs.nixlore.dev>
In-Reply-To: <16387@nixpkgs.nixlore.dev>
References: <16387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16387#issuecomment-252546080
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To compare: archlinux has /usr/lib/go and /usr/share/go. GOROOT is /usr/lib/go and share/go is the merging of both of those.

Additionally, my system has a ~/.nix-profile/share/go. if we install directly to $out then ~/.nix-profile would get the folders in GOROOT . ~/.nix-profile and /var/run/current-system/sw seem to mimic standard unix folders and NOT putting GOROOT in share or lib might break that pattern.

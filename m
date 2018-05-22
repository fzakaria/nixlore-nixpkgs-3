From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container destroy gives incorrect error if not running with super user privileges
Date: Tue, 22 May 2018 15:48:13 +0000
Message-ID: <40709.c391041676@nixpkgs.nixlore.dev>
In-Reply-To: <40709@nixpkgs.nixlore.dev>
References: <40709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40709#issuecomment-391041676
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like declarative containers are being identified by the fact that they don't have write permissions when they are created (because they live in the nix-store).

Perhaps it would be possible to determine if the container is declarative by looking at where the $confFile is and then checking if it is writable. My perl is not top notch so I don't know how to do that off the top of my head, but I'd guess it would involve doing some readlinks to determine the real path.

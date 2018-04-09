From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Mon, 09 Apr 2018 15:37:36 +0000
Message-ID: <38522.c379795648@nixpkgs.nixlore.dev>
In-Reply-To: <38522@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#issuecomment-379795648
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last thing, using `specialArgs` or an extended `lib` (independently of how it is extended) will prevent using the home-manager as a sub-module, which I think is desirable for use cases where the home manager is used to configure some NixOS users.

Therefore, we should find a solution for the `with` problem described in https://github.com/NixOS/nixpkgs/pull/38522#issuecomment-379584931

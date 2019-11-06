From: "merijnb" <merijnb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python: jupyter_console: 5.2.0 -> 6.0.0"
Date: Wed, 06 Nov 2019 19:30:45 +0000
Message-ID: <72926.c550464977@nixpkgs.nixlore.dev>
In-Reply-To: <72926@nixpkgs.nixlore.dev>
References: <72926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72926#issuecomment-550464977
X-GitHub-Login: merijnb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already "frozen", if you look at top-level/pythonPackages you'll see that 5.nix is only chosen for python versions below 3.5. This change is to a file named 5.nix, which really should be using a version that starts with 5. The default.nix is on 6.0.0 and that rightly sets the disabled flag. 

The alternative is just deleting this 5.nix and leaving Python 2.7 users in the cold.

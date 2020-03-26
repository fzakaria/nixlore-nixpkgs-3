From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add use-pkgs-prefix option to update script
Date: Thu, 26 Mar 2020 00:34:27 +0000
Message-ID: <83334.c604161030@nixpkgs.nixlore.dev>
In-Reply-To: <83334@nixpkgs.nixlore.dev>
References: <83334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83334#issuecomment-604161030
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of my "cleanup", I changed `list(map(lambda x: _commit(**x, **commit_options), results))` to `map(lambda x: _commit(**x, **commit_options), results)` forgetting that map produces a lazy generator. Fixed

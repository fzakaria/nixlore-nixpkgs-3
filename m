From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: init at 0.9.0.2017-11-09
Date: Fri, 17 Nov 2017 08:57:32 +0000
Message-ID: <31626.c345183657@nixpkgs.nixlore.dev>
In-Reply-To: <31626@nixpkgs.nixlore.dev>
References: <31626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31626#issuecomment-345183657
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gperftools do not become a dependency of the result because nothing in the result references them (the testing binary is not installed). You can confirm this with `nix-store -qR /nix/store/*-i3status-rust-0.9.0.2017-11-09`.

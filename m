From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Mon, 11 Jun 2018 22:03:00 +0000
Message-ID: <41863.c396401753@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396401753
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure looks like it is missing `libiconv`, which needs to be explicitly listed as in `buildInputs` for darwin (not for linux, since it's provided by glibc).

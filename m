From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_s?= =?utf-8?q?ystemd_units._Closes_#=E2=80=A6?=
Date: Fri, 24 May 2019 07:59:08 +0000
Message-ID: <23337.c495512249@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337#issuecomment-495512249
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced the spillover check with `1048576` + and repeated the 8-char longvar `131072` times. That caused systemd to complain.

I agree that with 1MB line length this is much less acute. My `getconf ARG_MAX` is 2MiB so it's still a problem but more theoretical at this point. Happy to close.

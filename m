From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 9.12 -> 9.13
Date: Wed, 23 Dec 2026 22:49:33 +0000
Message-ID: <606672.c8011886357@nixpkgs.nixlore.dev>
In-Reply-To: <606672@nixpkgs.nixlore.dev>
References: <606672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606672#issuecomment-8011886357
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, setting this did not help.

From what I understand from the function and the macro you asked me to set I assume this should use libc's `gethostbyname()`. I have not debugged this any further but it looks like glibc also tries to read /etc/services during the test which does not work. We have a hack in nixpkgs to set `$NIX_ETC_SERVICES` to another file, but that is specific to glibc and does not work for musl unfortunately.

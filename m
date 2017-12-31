From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson produces incorrect rpath for local libraries
Date: Sun, 31 Dec 2017 09:03:46 +0000
Message-ID: <31222.c354593067@nixpkgs.nixlore.dev>
In-Reply-To: <31222@nixpkgs.nixlore.dev>
References: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-354593067
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `libephysync.so` is not loadable. You can see it with `env LD_DEBUG=all`. `ldd .../libephysync.so` prints `libephymisc.so => not found`.

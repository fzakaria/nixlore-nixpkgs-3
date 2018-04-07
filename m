From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Sat, 07 Apr 2018 14:53:44 +0000
Message-ID: <35513.c379475023@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-379475023
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `libsystemd-shared` lives in a separate directory from the other libraries. Specifically it is in `out/lib/systemd`, while most libs are in `out/lib`. Making sure both are in RUNPATH will suffice, I think.

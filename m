From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 01:28:09 +0000
Message-ID: <50527.c439745781@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439745781
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked up how `cmake` and `meson` setup `ninja test`: with `cmake` it runs `ctest --force-new-ctest-process` and with `meson` it runs `meson test --no-rebuild --print-errorlogs`. The new ninja checkPhase seems to be an appropriate replacement for the meson checkPhase.

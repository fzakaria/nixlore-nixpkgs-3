From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium won't start under hardened profile
Date: Sun, 11 Jun 2017 19:13:59 +0000
Message-ID: <26511.c307650088@nixpkgs.nixlore.dev>
In-Reply-To: <26511@nixpkgs.nixlore.dev>
References: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511#issuecomment-307650088
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see I already have setuid bits enabled for my root filesystem;
Chromium's setuid sandbox doesn't work because I never enabled
`security.chromiumSuidSandbox.enable`. I'll try turning that on after
nixos-unstable updates and I can rebuild again without hitting #26431.

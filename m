From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: Sandbox the systemd service
Date: Sat, 06 Jul 2019 20:38:37 +0000
Message-ID: <64384.c508952238@nixpkgs.nixlore.dev>
In-Reply-To: <64384@nixpkgs.nixlore.dev>
References: <64384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64384#issuecomment-508952238
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a revised version with `confinement` enabled.  It appears that `confinement` makes `ProtectHome` and `ProtectSystem` unnecessary so I removed those.  While I was at it I decided to explicitly set to `false` the systemd settings which disagree with zerotier-one, in case the underlying defaults are changed at some point in the future.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix ntfy
Date: Mon, 14 Mar 2016 14:29:03 +0000
Message-ID: <13894.c196333427@nixpkgs.nixlore.dev>
In-Reply-To: <13894@nixpkgs.nixlore.dev>
References: <13894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13894#issuecomment-196333427
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm set `build-use-sandbox = true` in `nix.conf` or otherwise ensure that the build is sandboxed (I think that's why you're not seeing errors on your end). Hydra used to send build notifications, but does not appear to do so anymore (it got a bit spammy, that might be why).

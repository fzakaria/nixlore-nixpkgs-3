From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 18 Sep 2020 18:22:36 +0000
Message-ID: <9656.c695017642@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-695017642
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you could use `${config.security.wrapperDir}/slock`. But the [comment](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/wrappers/default.nix#L153) says it should never be overridden so hard-coding it is fine.

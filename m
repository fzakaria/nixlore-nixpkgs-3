From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support libGL in non-NixOS Nixpkgs
Date: Tue, 28 May 2019 19:57:01 +0000
Message-ID: <62169.c496665378@nixpkgs.nixlore.dev>
In-Reply-To: <62169@nixpkgs.nixlore.dev>
References: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169#issuecomment-496665378
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a better solution is to make it so that if the user puts the correct driver in the user profile (e.g. nvidia-x11), the libraries should be found automatically. The implementation would involve some fiddling with dispatch libraries and driver config files (some config files for these things currently specify a library name only).

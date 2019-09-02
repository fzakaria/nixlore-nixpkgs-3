From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Mon, 02 Sep 2019 20:38:59 +0000
Message-ID: <65399.c527239575@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-527239575
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr The interesting thing is that the VirtualBoxVM binary, when used with hardening, always unsets `QT_PLUGIN_PATH`. So the reason that it worked before cannot be that `QT_PLUGIN_PATH` happened to include the right paths. So just by what mechanism did it find the plugins before? Maybe something related to `propagatedBuildInputs`?

Though, it really does not matter any more because I've just managed to make it work and will open a PR soon.

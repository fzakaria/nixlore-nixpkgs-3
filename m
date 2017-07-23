From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Child Bash shells misbehave
Date: Sun, 23 Jul 2017 20:06:38 +0000
Message-ID: <27126.c317278369@nixpkgs.nixlore.dev>
In-Reply-To: <27126@nixpkgs.nixlore.dev>
References: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-317278369
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to use some premade Bash from bootstrap-tools or busybox.  And then we should use that premade Bash to build a real nixpkgs bash with readline support; I don't see the need for an intermediate Bash between those two that is just missing this one feature.

You said "space is default"; if you're implying that nix-shell should merge environment variables other than `PATH`, I'm not sure why.  The whole `__listDelims` thing seems premature since it will probably be fine for `nix-shell` to just know how the PATH works and treat it specially.

Thanks for the last comment though; I'm glad your on board with less shell script and more Nix :-)

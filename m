From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: clean up, make flags closer to default, official branding
Date: Fri, 01 Feb 2019 02:59:07 +0000
Message-ID: <55026.c459588054@nixpkgs.nixlore.dev>
In-Reply-To: <55026@nixpkgs.nixlore.dev>
References: <55026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55026#issuecomment-459588054
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sylvestre: Could you look at this again?

Section with flags is: https://github.com/NixOS/nixpkgs/blob/33ef0f72ec7028a0ad68d999d904f214f132f162/pkgs/applications/networking/mailreaders/thunderbird/default.nix#L94-L128

This has been largely based off Debian mozconfig, including vendored NSS/NSPR. We can't run tests since all builds are sandboxed, and other system libs contain Nix-specific patches.

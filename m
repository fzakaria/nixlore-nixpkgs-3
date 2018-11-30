From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certificates do not work inside Docker image inside nix-shell
Date: Fri, 30 Nov 2018 00:03:21 +0000
Message-ID: <48211.c443040264@nixpkgs.nixlore.dev>
In-Reply-To: <48211@nixpkgs.nixlore.dev>
References: <48211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48211#issuecomment-443040264
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it definitely shouldn't.On Nov 29, 2018 12:17, Daiderd Jordan <notifications@github.com> wrote:This usually works because distros (including nixos) will link the cert bundle in a global location that is found accidentally by things like curl. Using a pure shell is supposed to reproduce a build environment where you'd have the same problem so I don't think this is something nix should implicitly inherit from the parent shell.

—You are receiving this because you were mentioned.Reply to this email directly, view it on GitHub, or mute the thread.

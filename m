From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Sat, 23 Jun 2018 14:02:07 +0000
Message-ID: <42407.c399680510@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-399680510
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update: for some reason the "toolset" argument isn't evaluating the way we expect it to-- it defaults to "if <usingclang> then "clang" else <if cross and using gcc> then "gcc-cross" else null", but it seems to be null anyway--in fact inserting a trace shows it doesn't get evaluated anyway?

Perhaps due to the way things are chained from the other files into `generic.nix`?

No idea what happens if we set "toolset=gcc-cross" as this looks like we intend to do, but seems like a good place to start investigating.... :)

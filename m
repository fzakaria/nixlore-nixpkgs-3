From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 13 Oct 2016 12:19:19 +0000
Message-ID: <16540.c253497112@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-253497112
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I just noticed it in the `xcbuild` package yesterday when I was poking around. It appears to be a full reimplementation of the original, but I haven't tested it. The command-line options look the same though!

So basically, I'd probably use the `xcbuild` package, then use its `plutil` to generate the helper platform files, and then wrap those all up into a nix-level builder function. Or your setup hook is probably fine too come to think of it 👍

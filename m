From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Tue, 09 Jun 2015 12:49:03 +0000
Message-ID: <8204.c110346791@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-110346791
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, `<nixpkgs>`-style paths are basically an untracked impurity that can deeply and subtly change your expression's behavior, allowing what would otherwise be a pure expression (anywhere you import it) to access global state. I'm fine with them around "entry points", but if you ever find yourself processing a `<nixpkgs>` behind an `import`, I think you're in for some trouble/pain. The implementation of `eval-config` probably imports `configuration.nix` right now, but `configuration.nix` is still the "entry point" as far as the user is concerned. That's where my #8190 proposal is coming from, if anyone missed that.

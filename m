From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailpile now available as 1.0rc1
Date: Tue, 22 Aug 2017 14:25:12 +0000
Message-ID: <28111.c324042877@nixpkgs.nixlore.dev>
In-Reply-To: <28111@nixpkgs.nixlore.dev>
References: <28111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28111#issuecomment-324042877
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`FROM nixos/nix` will get you started. Here's a Dockerfile based on `lnl7/nix`, which is very similar: https://gist.github.com/MostAwesomeDude/be0bc41792d49a2887dd4100b54ca08a

Because of the way that Nix works, you're unlikely to be able to actually generate bleeding-edge images without annoying amounts of work inside Docker; the images that you generate will probably end up lagging somewhat behind the rest of nixpkgs-unstable. This isn't the end of the world, but it suggests that we should carry a Nix expression for Mailpile inside nixpkgs if folks would like to build it with e.g. a freshly-patched OpenSSL, and that we should build that expression from Hydra.

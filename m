From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Gradle-based applications
Date: Sat, 29 Jun 2019 02:52:19 +0000
Message-ID: <17342.c506920779@nixpkgs.nixlore.dev>
In-Reply-To: <17342@nixpkgs.nixlore.dev>
References: <17342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17342#issuecomment-506920779
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to build the `gradle2nix` application using the included `default.nix` script, then just run `[result]/bin/gradle2nix` in a Gradle project directory. This will generate a `gradle-env.json` and `gradle-env.nix` pair. You can then import the Nix expression and use it to build the project. See `default.nix` in the gradle2nix project itself for an example.

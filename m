From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby, bundix: bundlerEnv-based packages installs Gemfiles in ~/.nix-profile
Date: Fri, 16 Oct 2015 15:29:21 +0000
Message-ID: <10177.c148746880@nixpkgs.nixlore.dev>
In-Reply-To: <10177@nixpkgs.nixlore.dev>
References: <10177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10177#issuecomment-148746880
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a little time looking over bundlerEnv and there's a lot going on in here.

The method you mention for goPackages I don't think applies here because when a go binary is installed, it's static and doesn't rely on anything else.

bundix/bundlerEnv, on the other hand, relies on the $package-bundle completely and the -bin is just a stub to run the bundle. The gemfile has to exist in order to actually run the app, but it doesn't need to be Gemfile, as my referenced patch shows.

Ever since the ruby packaging was switched over to bundix, this existed and I haven't seen it addressed anywhere else.

From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Mon, 05 Mar 2018 20:22:05 +0000
Message-ID: <30881.c370551820@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-370551820
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea would be to change the [gitlab buildInputs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitlab/default.nix#L41) to:

    buildInputs = [ rubyEnv rubyEnv.wrappedRuby bundler tzdata git procps dpkg nettools ];

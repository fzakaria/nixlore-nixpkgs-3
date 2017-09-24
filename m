From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watson-ruby: init at 1.6.3
Date: Sun, 24 Sep 2017 14:07:35 +0000
Message-ID: <29702.rc140657381@nixpkgs.nixlore.dev>
In-Reply-To: <29702.patch.407d8dac85e9@nixpkgs.nixlore.dev>
References: <29702@nixpkgs.nixlore.dev> <29702.patch.407d8dac85e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29702#discussion_r140657381
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/watson-ruby/default.nix b/pkgs/development/tools/misc/watson-ruby/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  # expects Gemfile, Gemfile.lock and gemset.nix in the same directory
> +  gemdir = ./.;
> +
> +  meta = with lib; {
> +    description = "An inline issue manager";
> +    homepage    = http://goosecode.com/watson/;
> +    license     = with licenses; mit;
> +    maintainers = with maintainers; [ robertodr ];

You also need to declare this maintainer in `lib/maintainers.nix`.

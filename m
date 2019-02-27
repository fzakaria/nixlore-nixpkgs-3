From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Wed, 27 Feb 2019 13:43:51 +0000
Message-ID: <55636.rc260753345@nixpkgs.nixlore.dev>
In-Reply-To: <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev> <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#discussion_r260753345
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -197,36 +193,65 @@ let
> [...]
> -  ruby_2_6 = generic {
> +  ruby_2_6 = mkRuby {
>      version = rubyVersion "2" "6" "1" "";
>      sha256 = {
>        src = "1f0w37jz2ryvlx260rw3s3wl0wg7dkzphb54lpvrqg90pfvly0hp";
>        git = "07gp7df1izw9rdbp9ciw4q5kq8icx3zd5w1xrhwsw0dfbsmmnsrj";
>      };
> +    # no Rails Express patchset yet (2019-01-30)

The patchset is now available at https://github.com/rvm/rvm/blob/master/patchsets/ruby/2.6.1/railsexpress

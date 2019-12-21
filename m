From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Sat, 21 Dec 2019 10:18:14 +0000
Message-ID: <75566.rc360641363@nixpkgs.nixlore.dev>
In-Reply-To: <75566.rc357784860@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev> <75566.rc357784860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#discussion_r360641363
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9312,6 +9312,20 @@ in
>      ruby_2_5
>      ruby_2_6;
>  
> +  rubyMinimal = ruby.override {
> +    useRailsExpress = false;
> +    rubygemsSupport = false;
> +    zlibSupport = false;
> +    opensslSupport = false;

But if http clients are a thing most small ruby scripts would like to use, we should enable it.

For example the [home-manager service activation script](https://github.com/rycee/home-manager/blob/master/modules/systemd-activate.rb) doesn’t need SSL.

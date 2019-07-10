From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-mastodon: init at 1.4.2
Date: Wed, 10 Jul 2019 17:56:31 +0000
Message-ID: <64584.rc302196912@nixpkgs.nixlore.dev>
In-Reply-To: <64584.patch.d30080584b33@nixpkgs.nixlore.dev>
References: <64584@nixpkgs.nixlore.dev> <64584.patch.d30080584b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64584#discussion_r302196912
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  name = "bitlbee-mastodon-${version}";
> +  version = "v1.4.2";
> +
> +  src = fetchgit {
> +    url = "https://alexschroeder.ch/cgit/bitlbee-mastodon";
> +    rev = "aa9f9316b62231047175596b38ffb795a68d056b";

We can just use the tag revision here, saves time when updating versions

```suggestion
    rev = "v${version}";
```

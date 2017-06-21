From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve nixos test debug
Date: Wed, 21 Jun 2017 21:59:25 +0000
Message-ID: <26736.rc123377168@nixpkgs.nixlore.dev>
In-Reply-To: <26736.patch.3f40fcabbf69@nixpkgs.nixlore.dev>
References: <26736@nixpkgs.nixlore.dev> <26736.patch.3f40fcabbf69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26736#discussion_r123377168
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/Machine.pm b/nixos/lib/test-driver/Machine.pm
> @@ -572,6 +572,12 @@ sub waitForText {
>      my ($self, $regexp) = @_;
>      $self->nest("waiting for $regexp to appear on the screen", sub {
>          retry sub {
> +            my ($retries_remaining) = @_;
> +            if ($retries_remaining == 0) {

Just a note: Instead of unpacking the array, you could simply use `$_[0]` here as well.

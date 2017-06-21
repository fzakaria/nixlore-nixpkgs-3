From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve nixos test debug
Date: Wed, 21 Jun 2017 22:00:22 +0000
Message-ID: <26736.rc123377344@nixpkgs.nixlore.dev>
In-Reply-To: <26736.patch.3f40fcabbf69@nixpkgs.nixlore.dev>
References: <26736@nixpkgs.nixlore.dev> <26736.patch.3f40fcabbf69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26736#discussion_r123377344
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/Machine.pm b/nixos/lib/test-driver/Machine.pm
> @@ -219,8 +219,8 @@ sub waitForMonitorPrompt {
>  sub retry {
>      my ($coderef) = @_;
>      my $n;
> -    for ($n = 0; $n < 900; $n++) {
> -        return if &$coderef;
> +    for ($n = 899; $n >=0; $n--) {

nitpick: Missing space after `>=`.

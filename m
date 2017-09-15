From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] updating jetbrains channels; made unknown channel error non-fatal
Date: Fri, 15 Sep 2017 17:39:02 +0000
Message-ID: <29312.rc139208364@nixpkgs.nixlore.dev>
In-Reply-To: <29312.patch.0cb16ded8b9f@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev> <29312.patch.0cb16ded8b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312#discussion_r139208364
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update.pl b/pkgs/applications/editors/jetbrains/update.pl
> @@ -66,14 +66,15 @@ sub update_nix_block {
> [...]
> +        my $version_string = $latest_versions{$channel};
>          unless ( $sha256 ) {
>            my $full_version = $latest_versions{"full1_" . $channel};
> -          my $last_version_try = $latest_versions{$channel};
> -          $url =~ s/$last_version_try/$full_version/;
> +          $url =~ s/$version_string/$full_version/;
>  	  ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
> +	  $version_string = $full_version;

indentation :)

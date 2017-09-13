From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] updating jetbrains channels; made unknown channel error non-fatal
Date: Wed, 13 Sep 2017 21:12:55 +0000
Message-ID: <29312.rc138741125@nixpkgs.nixlore.dev>
In-Reply-To: <29312.patch.0cb16ded8b9f@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev> <29312.patch.0cb16ded8b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312#discussion_r138741125
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update.pl b/pkgs/applications/editors/jetbrains/update.pl
> @@ -27,43 +27,57 @@ sub get_latest_versions {
> [...]
> -      $block =~ s#version\s*=\s*"([^"]+)".+$#version = "$latest_versions{$channel}"; /* updated by script */#m;
> -      $block =~ s#sha256\s*=\s*"([^"]+)".+$#sha256 = "$sha256"; /* updated by script */#m;
> +    if ($latest_versions{$channel}) {
> +      my ($version) = $block =~ /version\s*=\s*"([^"]+)"/;
> +      die "no version in $block" unless $version;
> +      if ($version eq $latest_versions{$channel}) {
> +	print("$channel is up to date at $version\n");
> +      } else {

Did you mix spaces and tabs here?

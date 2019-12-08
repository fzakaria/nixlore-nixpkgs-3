From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel generate-config.pl: Show all errors, not just the first
Date: Sun, 08 Dec 2019 20:13:02 +0000
Message-ID: <75041.rc355211460@nixpkgs.nixlore.dev>
In-Reply-To: <75041.rc355211325@nixpkgs.nixlore.dev>
References: <75041@nixpkgs.nixlore.dev> <75041.rc355211325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75041#discussion_r355211460
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -136,10 +136,12 @@ sub runConfig {
>  }
>  close CONFIG;
>  
> +my $ret = 0;
>  foreach my $name (sort (keys %answers)) {
>      my $f = $requiredAnswers{$name} && $ignoreConfigErrors ne "1"
> -        ? sub { die "error: " . $_[0]; } : sub { warn "warning: " . $_[0]; };
> +        ? sub { warn "error: " . $_[0]; $ret = -1; } : sub { warn "warning: " . $_[0]; };

Uhm, having just said that, it seems perl die actually returns -1/255 :-)

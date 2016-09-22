From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Thu, 22 Sep 2016 09:17:23 +0000
Message-ID: <18825.rc80002108@nixpkgs.nixlore.dev>
In-Reply-To: <18825.rc79995737@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev> <18825.rc79995737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#discussion_r80002108
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -309,14 +290,14 @@ sub safeRemoveTree {
> [...]
>  }
>  
>  elsif ($action eq "run") {
>      shift @ARGV; shift @ARGV;
>      # Escape command.
>      my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV);
> -    runInContainer("@su@", "root", "-l", "-c", "exec " . $s);
> +    exec("machinectl", "--quiet", "shell", $containerName, "/bin/sh", "-l", "-c", $s);

The current escaping is broken as it does not cover all shell meta characters.
**UPDATE** ok. it seems to work.

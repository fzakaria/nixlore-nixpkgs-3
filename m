From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Thu, 22 Sep 2016 08:34:31 +0000
Message-ID: <18825.rc79995737@nixpkgs.nixlore.dev>
In-Reply-To: <18825.patch.353a565f3090@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev> <18825.patch.353a565f3090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#discussion_r79995737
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

It would be cool, if the shell would not interpret the arguments
passed to the commands. 
Otherwise people have to use double escaping.
LXC suffers from the same problems.
I only fear this would break backward compatibility:

Ideally the shell would receive the arguments in the following way.

``` perl
exec("machinectl", "--quiet", "shell", $containerName, "/bin/sh", "-l", "-c", 'exec "$@"', @ARGV);
```

I am not sure, if this is the correct perl syntax to achieve, what I want.

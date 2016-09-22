From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Thu, 22 Sep 2016 09:01:18 +0000
Message-ID: <18825.rc79999650@nixpkgs.nixlore.dev>
In-Reply-To: <18825.rc79995737@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev> <18825.rc79995737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#discussion_r79999650
X-GitHub-Login: wlhlm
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

@Mic92 That is exactly how it this works. Notice the line above (`my $s...`), which already escapes the arguments.

```
# nixos-container run vpn echo \$PATH
Connected to machine vpn. Press ^] three times within 1s to exit session.
$PATH
Connection to machine vpn terminated.
```

But this already worked before.

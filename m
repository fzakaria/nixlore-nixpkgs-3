From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Thu, 03 Nov 2016 13:17:26 +0000
Message-ID: <18825.c258139125@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-258139125
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem was there even _before_ this PR landed and indeed has nothing to do with `machinectl` in particular. See how the argument is escaped and mangled into a single string (`my $s = join...`):
``` perl
elsif ($action eq "run") {
    shift @ARGV; shift @ARGV;
    # Escape command.
    my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV); # <=========
    exec("machinectl", "--quiet", "shell", $containerName, "/bin/sh", "-l", "-c", $s);
}
```
I've extracted this line into a standalone perl script. Let's see:
```
$ cat foo.pl
my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV);
print $s;
$ perl foo.pl 'cd /var && ls -la'
'cd /var && ls -la'
$ perl foo.pl cd /var \&\& ls -la
'cd' '/var' '&&' 'ls' '-l'
```
Everything argument after `nixos-containter run <container>` is wrapped in `'` (single-quotes).

Can you try the following:
``` diff
diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
index 5cb7e3b..d21fc78 100755
--- a/pkgs/tools/virtualization/nixos-container/nixos-container.pl
+++ b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
@@ -295,8 +295,7 @@ elsif ($action eq "root-login") {

 elsif ($action eq "run") {
     shift @ARGV; shift @ARGV;
-    # Escape command.
-    my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV);
+    my $s = join(' ', @ARGV);
     exec("machinectl", "--quiet", "shell", $containerName, "/bin/sh", "-l", "-c", $s);
 }

```

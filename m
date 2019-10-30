From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cracklib "error loading dictionary"
Date: Wed, 30 Oct 2019 09:45:31 +0000
Message-ID: <56179.c547818419@nixpkgs.nixlore.dev>
In-Reply-To: <56179@nixpkgs.nixlore.dev>
References: <56179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56179#issuecomment-547818419
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still broken on nixos1909

<pre>
$ nix-shell -p cracklib --run 'echo "password" | cracklib-check'
 /nix/store/fclk0xgxj2z2ynxfx72amjpwp77w65rh-cracklib-2.9.6/share/cracklib/pw_dict.pwd.gz:
 No such file or directory
 password: error loading dictionary

$ nix-shell -p libpwquality --run 'pwscore <<<"password"'
 /nix/store/fclk0xgxj2z2ynxfx72amjpwp77w65rh-cracklib-2.9.6/share/cracklib/pw_dict.pwd.gz:
 No such file or directory
 Password quality check failed:
  The password fails the dictionary check - error loading dictionary

$ ls -l  /nix/store/fclk0xgxj2z2ynxfx72amjpwp77w65rh-cracklib-2.9.6/share/cracklib
total 492
-r--r--r-- 1 root root    360 Jan  1  1970 cracklib.magic
-r--r--r-- 1 root root 492822 Jan  1  1970 cracklib-small
</pre>

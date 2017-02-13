From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] test all postgresql versions, test server restart (#1735)
Date: Mon, 13 Feb 2017 22:09:44 +0000
Message-ID: <22655.rc100911537@nixpkgs.nixlore.dev>
In-Reply-To: <22655.rc100909994@nixpkgs.nixlore.dev>
References: <22655@nixpkgs.nixlore.dev> <22655.rc100909994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22655#discussion_r100911537
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -1,26 +1,44 @@
> [...]
> -  testScript = ''
> -    startAll;
> -    $master->waitForUnit("postgresql");
> -    $master->sleep(10); # Hopefully this is long enough!!
> -    $master->succeed("echo 'select 1' | sudo -u postgres psql");
> -  '';
> +  testScript = builtins.concatStringsSep "\n" (map (p: ''
> +    ${"$"}${p}->start;

@basvandijk for sure I tried that! but didn't work, there is some overlap with perl but didn't investigated for too long :-)
I did again:
```
  testScript = builtins.concatStringsSep "\n" (map (p: ''
    $${p}->start;
    ${"$"}${p}->waitForUnit("postgresql");
```
and this renders to
```
$${p}->start;
$postgresql96->waitForUnit("postgresql");
```
and throws and error:
```
error: Global symbol "$p" requires explicit package name (did you forget to declare "my $p"?) at (eval 15) line 1.
```

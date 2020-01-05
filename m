From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ihatemoney: init at 4.1 plus module and test
Date: Sun, 05 Jan 2020 01:07:48 +0000
Message-ID: <68973.rc363063372@nixpkgs.nixlore.dev>
In-Reply-To: <68973.patch.665fee312a03@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev> <68973.patch.665fee312a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973#discussion_r363063372
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ihatemoney.nix b/nixos/tests/ihatemoney.nix
> @@ -0,0 +1,49 @@
> [...]
> +    testScript = ''
> +      $machine->waitForOpenPort(8000);
> +      $machine->waitForUnit("uwsgi.service");
> +      my $return = $machine->succeed("curl -X POST http://localhost:8000/api/projects -d 'name=yay&id=yay&password=yay&contact_email=yay\@example.com'");
> +      die "wrong project id $return" unless "\"yay\"\n" eq $return;
> +      my $timestamp = $machine->succeed("stat --printf %Y /var/lib/ihatemoney/secret_key");
> +      my $owner = $machine->succeed("stat --printf %U:%G /var/lib/ihatemoney/secret_key");
> +      die "wrong owership for the secret key: $owner, is uwsgi running as the right user ?" unless $owner eq "ihatemoney:ihatemoney";

```suggestion
      die "wrong ownership for the secret key: $owner, is uwsgi running as the right user ?" unless $owner eq "ihatemoney:ihatemoney";
```

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve docs
Date: Mon, 17 Sep 2018 12:46:41 +0000
Message-ID: <46777.rc218053824@nixpkgs.nixlore.dev>
In-Reply-To: <46777.patch.b0956b0ae3e8@nixpkgs.nixlore.dev>
References: <46777@nixpkgs.nixlore.dev> <46777.patch.b0956b0ae3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46777#discussion_r218053824
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.xml b/nixos/doc/manual/development/writing-nixos-tests.xml
> @@ -108,7 +108,7 @@ xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualis
>  <programlisting>
>  $machine->start;
>  $machine->waitForUnit("default.target");
> -$machine->succeed("uname") =~ /Linux/;
> +die unless $machine->succeed("uname") =~ /Linux/;

I don't love this change because it isn't actually something we ever _do_ in the tests (there are no `die unless`s) but I do agree we shouldn't have the comparison just be ignored.

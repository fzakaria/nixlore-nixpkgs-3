From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve docs
Date: Mon, 17 Sep 2018 13:08:08 +0000
Message-ID: <46777.rc218060689@nixpkgs.nixlore.dev>
In-Reply-To: <46777.rc218053824@nixpkgs.nixlore.dev>
References: <46777@nixpkgs.nixlore.dev> <46777.rc218053824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46777#discussion_r218060689
X-GitHub-Login: erikarvstedt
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

Should I change it to `$machine->succeed('[[ $(uname) =~ Linux ]]')` then?

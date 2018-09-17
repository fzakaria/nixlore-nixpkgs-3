From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve docs
Date: Mon, 17 Sep 2018 12:40:43 +0000
Message-ID: <46777.rc218052035@nixpkgs.nixlore.dev>
In-Reply-To: <46777.patch.a91330a41b54@nixpkgs.nixlore.dev>
References: <46777@nixpkgs.nixlore.dev> <46777.patch.a91330a41b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46777#discussion_r218052035
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.xml b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
> @@ -19,11 +19,13 @@ starting VDE switch for network 1
> [...]
> +&gt; print($machine->succeed("pwd"), "\n") # Show stdout of command
>  </screen>
>    The function <command>testScript</command> executes the entire test script
>    and drops you back into the test driver command line upon its completion.
>    This allows you to inspect the state of the VMs after the test (e.g. to debug
> -  the test script).
> +  the test script). The machine state is kept across VM restarts in
> +  <filename>/tmp/vm-state-</filename><varname>machinename</varname>.

This should probably be in a separate para.

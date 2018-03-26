From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make Nixpkgs docs less frustrating to hack on
Date: Mon, 26 Mar 2018 11:23:02 +0000
Message-ID: <37749.rc177056442@nixpkgs.nixlore.dev>
In-Reply-To: <37749.rc176951415@nixpkgs.nixlore.dev>
References: <37749@nixpkgs.nixlore.dev> <37749.rc176951415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37749#discussion_r177056442
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing.xml b/doc/contributing.xml
> @@ -6,12 +6,28 @@
> [...]
> +<screen>
> +  $ cd /path/to/nixpkgs/doc
> +  $ nix-shell
> +  [nix-shell]$ make
> +</screen>
> +
> +<para>If you experience problems, run <command>xmloscopy --docbook5
> +./manual.xml ./manual-full.xml</command> inside the nix-shell to help

its complicated because this is the only one that won't work with the default.nix, where the makefile will be called automatically.

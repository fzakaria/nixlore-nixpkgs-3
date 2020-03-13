From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Fri, 13 Mar 2020 20:31:37 +0000
Message-ID: <80447.rc392455764@nixpkgs.nixlore.dev>
In-Reply-To: <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r392455764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -720,6 +720,66 @@ auth required pam_succeed_if.so uid >= 1000 quiet
> [...]
> +       the database yourself. An example for this can be found in <literal>&lt;nixpkgs/nixos/tests/matrix-synapse.nix&gt;</literal>:
> +<programlisting>{ ... }: {
> +  services.matrix-synapse = {
> +   <link linkend="opt-services.matrix-synapse.enable">enable</link> = true;
> +   /* and all the other config you've defined here */
> +  };
> +  <link linkend="opt-services.postgresql.enable">services.postgresql.enable</link> = true;
> +  <link linkend="opt-services.postgresql.initialScript">services.postgresql.initialScript</link> = ''

This SQL will only execute if `postgresql` has never ran before. It seems possible this documentation wouldn't work for a at least a number of users.

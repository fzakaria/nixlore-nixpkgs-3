From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 17:42:45 +0000
Message-ID: <66482.rc312748222@nixpkgs.nixlore.dev>
In-Reply-To: <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev> <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#discussion_r312748222
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -403,6 +403,26 @@
> [...]
> +      recommends prefixing all filenames in <literal>/etc/sysctl.d</literal> with a
> +      two-digit number and a dash to simplify the ordering of the files.
> +    </para>
> +   </listitem>
> +   <listitem>
> +     <para>
> +       We now install the sysctl snippets shipped with systemd. Apart from some loose reverse path
> +       filtering and source routing filtering, this enables <literal>fq_codel</literal> as a packet

"some loose reverse path filtering and source routing filtering" sounds important. Can you go in to more detail about what changed from (old) to (new), and its impact?

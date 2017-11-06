From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs and glibc: explicit comments on glibc executables not being in the first output
Date: Mon, 06 Nov 2017 21:21:16 +0000
Message-ID: <31320.rc149206787@nixpkgs.nixlore.dev>
In-Reply-To: <31320.rc149182810@nixpkgs.nixlore.dev>
References: <31320@nixpkgs.nixlore.dev> <31320.rc149182810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31320#discussion_r149206787
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
> @@ -36,10 +36,16 @@
>    <para>Here you find how to write a derivation that produces multiple outputs.</para>
>    <para>In nixpkgs there is a framework supporting multiple-output derivations. It tries to cover most cases by default behavior.  You can find the source separated in &lt;<filename>nixpkgs/pkgs/build-support/setup-hooks/multiple-outputs.sh</filename>&gt;; it's relatively well-readable.  The whole machinery is triggered by defining the <varname>outputs</varname> attribute to contain the list of desired output names (strings).</para>
>    <programlisting>outputs = [ "bin" "dev" "out" "doc" ];</programlisting>
> -  <para>Often such a single line is enough.  For each output an equally named environment variable is passed to the builder and contains the path in nix store for that output.  By convention, the first output should contain the executable programs provided by the package as that output is used by Nix in string conversions, allowing references to binaries like <literal>${pkgs.perl}/bin/perl</literal> to always work. Typically you also want to have the main <varname>out</varname> output, as it catches any files that didn't get elsewhere.</para>
> -
> +  <para>Often such a single line is enough.  For each output an equally named environment variable is passed to the builder and contains the path in nix store for that output. Typically you also want to have the main <varname>out</varname> output, as it catches any files that didn't get elsewhere.</para>

I merely moved it this sentence. Btw, Is there a style guide. If there is, it is not that easily discoverable IMO.

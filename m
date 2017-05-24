From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 06:44:02 +0000
Message-ID: <26037.rc118173465@nixpkgs.nixlore.dev>
In-Reply-To: <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118173465
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -184,12 +204,28 @@
> [...]
> -    Many sources (manual, wiki, etc) probably mention passing <varname>system</varname>, <varname>platform</varname>, and, optionally, <varname>crossSystem</varname> to nixpkgs:
> -    <literal>import &lt;nixpkgs&gt; { system = ..; platform = ..; crossSystem = ..; }</literal>.
> -    <varname>system</varname> and <varname>platform</varname> together determine the system on which packages are built, and <varname>crossSystem</varname> specifies the platform on which packages are ultimately intended to run, if it is different.
> -    This still works, but with more recent changes, one can alternatively pass <varname>localSystem</varname>, containing <varname>system</varname> and <varname>platform</varname>, for symmetry.
> +    Nixpkgs can be instantiated with <varname>localSystem</varname> alone, in which case there is no cross compiling and everything is built by and for that system,
> +    or also with <varname>crossSystem</varname>, in which case packages run on the latter, but all building happens on the former.
> +    Both parameters take the same schema as the 3 (build, host, and target) platforms defined in the previous section.
> +    As mentioned above, <literal>lib.systems.examples</literal> has some ones which are used in practice.

not sure what's correct here but 'ones' is awkward. maybe replace it with "platforms" or something else

From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 05 Oct 2026 18:30:31 +0000
Message-ID: <525946.rc4187399387@nixpkgs.nixlore.dev>
In-Reply-To: <525946.rc4184148149@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.rc4184148149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4187399387
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005183031.OUra538ATjowMyuG4cobgleis2TMkO8njE8dwIwktPI@z>

> diff --git a/pkgs/by-name/el/elasticsearch8/package.nix b/pkgs/by-name/el/elasticsearch8/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +            # The bundled JDK lives at $out/jdk. The launcher would normally
> +            # resolve `$ES_HOME/jdk/bin/java`, but the NixOS service overrides
> +            # `ES_HOME` to the data dir, so pin `ES_JAVA_HOME` to the store
> +            # path instead. Users can still override by exporting it.
> +            substituteInPlace $out/bin/elasticsearch-env \
> +              --replace '# now set the path to java' \
> +              'if [ -z "$ES_JAVA_HOME" ]; then ES_JAVA_HOME="'"$out"'/jdk"; fi
> +        # now set the path to java'

i changed it to use a patch file now

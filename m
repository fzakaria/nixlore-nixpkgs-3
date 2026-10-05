From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 05 Oct 2026 12:49:53 +0000
Message-ID: <525946.rc4184148149@nixpkgs.nixlore.dev>
In-Reply-To: <525946.patch.25ae6e1c57ef@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.patch.25ae6e1c57ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4184148149
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005124953.sCIRaXdKLh3lnmDL60Uwcie959pKuECF6r-68fEcELE@z>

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

I really dislike using `substituteInPlace` for these replacements, can we come up with another more readable way instead?

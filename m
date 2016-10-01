From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstash: wrapProgram to provide jre at runtime
Date: Sat, 01 Oct 2016 08:00:55 +0000
Message-ID: <19096.rc81445867@nixpkgs.nixlore.dev>
In-Reply-To: <19096.patch.db83745e9577@nixpkgs.nixlore.dev>
References: <19096@nixpkgs.nixlore.dev> <19096.patch.db83745e9577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19096#discussion_r81445867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/logstash/default.nix b/pkgs/tools/misc/logstash/default.nix
> @@ -14,10 +14,22 @@ stdenv.mkDerivation rec {
> [...]
> +	
> +    wrapProgram $out/bin/logstash \
> +       --set JAVA_HOME "${jre}"
> +	   
> +    wrapProgram $out/bin/rspec \
> +       --set JAVA_HOME "${jre}"
> +	
> +	wrapProgram $out/bin/logstash-plugin \

indentation

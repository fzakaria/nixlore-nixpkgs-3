From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache Flume Initial Package 1.9.0
Date: Sun, 02 Jun 2019 00:14:57 +0000
Message-ID: <58728.rc289622141@nixpkgs.nixlore.dev>
In-Reply-To: <58728.patch.d6b443fc396c@nixpkgs.nixlore.dev>
References: <58728@nixpkgs.nixlore.dev> <58728.patch.d6b443fc396c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58728#discussion_r289622141
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-flume/default.nix b/pkgs/servers/apache-flume/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --set FLUME_HOME "$out" \
> +      --set JAVA_HOME "${jre}"
> +    chmod +x $out/bin\/*
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://flume.apache.org;
> +    description = "Flume is a distributed, reliable, and available service for efficiently collecting, aggregating, and moving large amounts of log data.";

Please follow https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes

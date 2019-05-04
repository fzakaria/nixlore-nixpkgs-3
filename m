From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluent-bit: init at 1.0.6
Date: Sat, 04 May 2019 14:35:31 +0000
Message-ID: <60887.rc280983831@nixpkgs.nixlore.dev>
In-Reply-To: <60887.rc280967900@nixpkgs.nixlore.dev>
References: <60887@nixpkgs.nixlore.dev> <60887.rc280967900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60887#discussion_r280983831
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +  name = "fluentbit";
> +  version = "1.0.6";
> +  buildInputs = [ cmake ];
> +  builder = ./builder.sh;
> +
> +  meta = with stdenv.lib; {
> +    description = "fluentbit";

E.g.: "Multi-platform Log Processor and Forwarder which allows you to collect data/logs from different sources, unify and send them to multiple destinations"
Maybe just that: "Multi-platform Log Processor and Forwarder" and the rest as `longDescription`

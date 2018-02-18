From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 1.16.1 -> 1.24.3
Date: Sun, 18 Feb 2018 13:40:01 +0000
Message-ID: <35104.rc168951998@nixpkgs.nixlore.dev>
In-Reply-To: <35104.patch.3efb9698d66a@nixpkgs.nixlore.dev>
References: <35104@nixpkgs.nixlore.dev> <35104.patch.3efb9698d66a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35104#discussion_r168951998
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -1,26 +1,50 @@
> [...]
> -      }
> -    else
> -      fetchurl {
> -        url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${version}/sdk/dartsdk-linux-ia32-release.zip";
> -        sha256 = "0jfwzc3jbk4n5j9ka59s9bkb25l5g85fl1nf676mvj36swcfykx3";
> -      };
> +
> +  src = sources."${version}-${stdenv.system}";

iirc, using `or (throw "unsupported system: ${stdenv.system}")` here would be nicer than raw lookup error.

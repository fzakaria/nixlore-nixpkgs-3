From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Sat, 29 Dec 2018 00:45:39 +0000
Message-ID: <51721.rc244434778@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc244058397@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc244058397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244434778
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
> @@ -0,0 +1,12 @@
> +{ buildEnv, gawk, makeWrapper, extensions ? []}:
> +buildEnv rec {
> +    name = "${gawk.name}-with-extensions";
> +    paths = [ gawk ] ++ extensions;
> +    pathsToLink = [ "/bin" "/etc" "/include" "/lib" "/libexec" "/share" ];

This pulls in all of gawk to a single directory. There is probably a cleaner way to accomplish this, but it's what I was able to get working.

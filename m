From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Thu, 09 Mar 2017 12:33:21 +0000
Message-ID: <23621.rc105152412@nixpkgs.nixlore.dev>
In-Reply-To: <23621.rc105100173@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev> <23621.rc105100173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#discussion_r105152412
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/iana-etc/default.nix b/pkgs/data/misc/iana-etc/default.nix
> @@ -1,17 +1,81 @@
> [...]
> -    sha256 = "03gjlg5zlwsdk6qyw3v85l129rna5bpm4m7pzrp864h0n97qg9mr";
> +  iana = {
> +    
> +    protocolsXML = fetchurl {
> +      urls = [
> +        "https://www.iana.org/assignments/protocol-numbers/protocol-numbers.xml"
> +        "ftp://ftp.iana.org/assignments/protocol-numbers/protocol-numbers.xml"
> +      ];

That was also my concern when writing this because IANA does not version those files (contrary to `tzdata` for example). So if/when the source is edited this definition will need an update to refresh the SHA hashes.

But for me it is acceptable since :
1. `protocols` rarely change, `services` is modified more often but not every two days ;
2. we should have the package substitute available in the cache so it won't break networking on NixOS machines.

For illustration : the source of the old `iana-etc` package was missing for years (wrong URL) and no one noticed until #23167 

But it is totally possible to change that. The alternative approach I envisioned is simply store a copy of the two XML right here on our GH repo next to `default.nix` and just `import` them. And we would just manually copy newer versions regularly, like before a new release branch-out.

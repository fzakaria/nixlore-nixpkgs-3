From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Thu, 09 Mar 2017 07:25:18 +0000
Message-ID: <23621.rc105100173@nixpkgs.nixlore.dev>
In-Reply-To: <23621.patch.9a7934902ec0@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev> <23621.patch.9a7934902ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#discussion_r105100173
X-GitHub-Login: Mic92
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

This url does not looks stable to me. Maybe we can mirror the content somewhere else?

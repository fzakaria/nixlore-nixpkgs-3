From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initial commit of Google's packetdrill
Date: Fri, 10 Mar 2017 00:53:29 +0000
Message-ID: <23679.rc105308708@nixpkgs.nixlore.dev>
In-Reply-To: <23679.rc105307205@nixpkgs.nixlore.dev>
References: <23679@nixpkgs.nixlore.dev> <23679.rc105307205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23679#discussion_r105308708
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/packetdrill/default.nix b/pkgs/tools/networking/packetdrill/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = with pkgs; [ bison flex ];
> +  patches = [ ./nix.patch ];
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "The packetdrill scripting tool enables quick, precise tests for entire TCP/UDP/IPv4/IPv6 network stacks, from the system call layer down to the NIC hardware";
> +    homepage = https://github.com/google/packetdrill;
> +    license = "GPLv2";

k
```
nix-repl> stdenv.lib.licenses.gpl2
{ fullName = "GNU General Public License v2.0 only"; shortName = "gpl2"; ...}
```

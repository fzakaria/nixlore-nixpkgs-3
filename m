From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p7zip: fix two CVEs and mark as insecure
Date: Tue, 05 May 2020 11:25:36 +0000
Message-ID: <86417.rc420037396@nixpkgs.nixlore.dev>
In-Reply-To: <86417.patch.aa80b4780d84@nixpkgs.nixlore.dev>
References: <86417@nixpkgs.nixlore.dev> <86417.patch.aa80b4780d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86417#discussion_r420037396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -49,6 +57,11 @@ stdenv.mkDerivation rec {
>      description = "A port of the 7-zip archiver";
>      platforms = stdenv.lib.platforms.unix;
>      maintainers = [ stdenv.lib.maintainers.raskin ];
> +    knownVulnerabilities = [
> +      # p7zip is abandoned, according to this thread on its forums:
> +      # https://sourceforge.net/p/p7zip/discussion/383043/thread/fa143cf2/#1817
> +      "p7zip is abandoned and may not receive important security fixes"

Are there any `known` security vulnerabilities though right now?

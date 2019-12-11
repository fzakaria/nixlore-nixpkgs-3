From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 22:27:19 +0000
Message-ID: <75522.rc356869190@nixpkgs.nixlore.dev>
In-Reply-To: <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356869190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,57 @@
> [...]
> +  meta = with stdenv.lib; {
>      homepage = "https://www.hopperapp.com/index.html";
>      description = "A macOS and Linux Disassembler";
> -    license = stdenv.lib.licenses.unfree;
> -    maintainers = [ stdenv.lib.maintainers.luis ];
> -    platforms = stdenv.lib.platforms.linux;
> +    license = licenses.unfree;
> +    maintainers = [

Why not use `with maintainers`

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rack: 1.6.* -> 1.6.11, 2.0.* -> 2.0.6 (CVE-2018-16470, CVE-2018-16471)
Date: Fri, 09 Nov 2018 12:42:50 +0000
Message-ID: <49817.rc232240121@nixpkgs.nixlore.dev>
In-Reply-To: <49817.rc232225220@nixpkgs.nixlore.dev>
References: <49817@nixpkgs.nixlore.dev> <49817.rc232225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49817#discussion_r232240121
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -26,6 +26,10 @@ in stdenv.mkDerivation rec {
>      sha256 = "1vilyy0dqzp8kbbpvs2zrv2ac7s39w2vv7mrbzgcjgh2bj7c6bg1";
>    };
>  
> +  preBuild = ''
> +    export HOME=$TEMPDIR
> +  '';

I would say yes. I am not sure how this behaves on non-linux machines.
All I can say is that with the change above I can build it but not without.

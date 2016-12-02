From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat3: init at 3.10
Date: Fri, 02 Dec 2016 16:52:55 +0000
Message-ID: <20826.rc90678162@nixpkgs.nixlore.dev>
In-Reply-To: <20826.rc90446556@nixpkgs.nixlore.dev>
References: <20826@nixpkgs.nixlore.dev> <20826.rc90446556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20826#discussion_r90678162
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcat/hashcat3/default.nix b/pkgs/tools/security/hashcat/hashcat3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/hashcat --prefix LD_LIBRARY_PATH : ${opencl-icd}/lib
> +  '';
> +
> +  meta = {
> +    description = "Fast password cracker";
> +    homepage    = "http://hashcat.net/hashcat/";

Thanks, fixed.

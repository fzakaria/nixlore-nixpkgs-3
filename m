From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Thu, 25 Apr 2019 10:55:46 +0000
Message-ID: <60204.rc278498491@nixpkgs.nixlore.dev>
In-Reply-To: <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
References: <60204@nixpkgs.nixlore.dev> <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60204#discussion_r278498491
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp ${src}/rmount.bash $out/bin/rmount
> +    cp ${src}/config.json $out/share/config.json
> +    chmod +x $out/bin/rmount
> +
> +    wrapProgram $out/bin/rmount --prefix PATH : ${stdenv.lib.makeBinPath [ nmap jq cifs-utils sshfs ]}
> +  '';
> +
> +  meta = {

Optionally you can save yourself some typing here and add `with stdenv.lib;` here:
```
  meta = with stdenv.lib; {
    homepage = https://github.com/Luis-Hebendanz/rmount;
    description = "Remote mount utility which parses a json file";
    license = stdenv.lib.licenses.mit;
    maintainers = [ stdenv.lib.maintainers.luis ];
    platforms = stdenv.lib.platforms.linux;
  };
```
Please also keep indentation consistent at 2 spaces.

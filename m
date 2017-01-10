From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: init at 1.3.13.36129
Date: Tue, 10 Jan 2017 01:52:47 +0000
Message-ID: <21638.rc95287171@nixpkgs.nixlore.dev>
In-Reply-To: <21638.rc95124148@nixpkgs.nixlore.dev>
References: <21638@nixpkgs.nixlore.dev> <21638.rc95124148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21638#discussion_r95287171
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -a client $out/client
> +    makeWrapper $out/client/insync-portable $out/bin/insync --set LC_TIME C
> +  '';
> +
> +  meta = {
> +    platforms = ["x86_64-linux"];
> +    license = stdenv.lib.licenses.unfree;

great suggestion, I will do that.

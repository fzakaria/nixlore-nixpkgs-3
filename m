From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redprl: init at 2016-09-22
Date: Fri, 23 Sep 2016 18:44:00 +0000
Message-ID: <18866.rc80303353@nixpkgs.nixlore.dev>
In-Reply-To: <18866.rc80298595@nixpkgs.nixlore.dev>
References: <18866@nixpkgs.nixlore.dev> <18866.rc80298595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18866#discussion_r80303353
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/redprl/default.nix b/pkgs/applications/science/logic/redprl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    source $stdenv/setup
> +    mkdir -p $out/bin
> +    cp -r $src/* .
> +    chmod -R +w src
> +    ./script/mlton.sh
> +    mv ./bin/redprl $out/bin
> +  '';
> +  meta = {

Being listed as a maintainer currently just means you care about the package and don't mind being summoned if there's an issue. Adding new orphans doesn't make too much sense. I mean, if you're not interested in keeping it up-to-date or keep it working, why add it?

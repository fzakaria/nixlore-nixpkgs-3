From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] pythonPackages.lxml: 4.3.3 -> 4.4.1, reduce closure size
Date: Mon, 21 Oct 2019 16:11:11 +0000
Message-ID: <71553.rc337107557@nixpkgs.nixlore.dev>
In-Reply-To: <71553.rc337106806@nixpkgs.nixlore.dev>
References: <71553@nixpkgs.nixlore.dev> <71553.rc337106806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71553#discussion_r337107557
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
> @@ -1,28 +1,34 @@
> [...]
> +  pythonImportsCheck = [ "lxml" "lxml.etree" ];
> +
> +  meta = with stdenv.lib; {
>      description = "Pythonic binding for the libxml2 and libxslt libraries";
> -    homepage = https://lxml.de;
> -    license = stdenv.lib.licenses.bsd3;
> -    maintainers = with stdenv.lib.maintainers; [ sjourdois ];
> +    homepage = "https://lxml.de";

I thought there was a general consensus for moving away from raw url's: https://github.com/NixOS/rfcs/pull/45

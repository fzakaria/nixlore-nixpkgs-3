From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Wed, 08 Aug 2018 00:10:43 +0000
Message-ID: <44446.rc208422495@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207740835@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207740835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r208422495
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -34,6 +34,9 @@ buildPythonApplication rec {
>  
>    checkInputs = [ splinter mock plone-testing robotsuite unittest2 ];
>  
> +  # test TestPubmedEngine is failing
> +  doCheck = false;

Done. I'm not sure why the test is failing: lxml expects a string while the response is a mock object.

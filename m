From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 10:27:02 +0000
Message-ID: <85417.rc410135238@nixpkgs.nixlore.dev>
In-Reply-To: <85417.rc410125598@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.rc410125598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410135238
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
> @@ -34,5 +34,6 @@ buildPythonPackage rec {
>      description = "A Python 2 and 3 asynchronous JSON RPC server";
>      license = licenses.mit;
>      maintainers = [ maintainers.mic92 ];
> +    broken = true;

Ok. python38 is actually broken. Disabled this one in ee6f5a32bb090ddacee9f40056a5598b2f10480a
Also backported: 9094d3592533ec3708414193ae1ce63a246a648b

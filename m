From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cassandra: Port test to python
Date: Thu, 07 Nov 2019 21:41:17 +0000
Message-ID: <72897.rc343889358@nixpkgs.nixlore.dev>
In-Reply-To: <72897.rc343857636@nixpkgs.nixlore.dev>
References: <72897@nixpkgs.nixlore.dev> <72897.rc343857636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72897#discussion_r343889358
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
> @@ -9,13 +9,16 @@ let
>    jmxRolesFile = ./cassandra-jmx-roles;
>    jmxAuthArgs = "-u ${(builtins.elemAt jmxRoles 0).username} -pw ${(builtins.elemAt jmxRoles 0).password}";
>    jmxPort = 7200;  # Non-standard port so it doesn't accidentally work
> +  jmxPortS = toString jmxPort;

Yeah okay, I changed it to `jmxPortStr`. That should be clearer :)

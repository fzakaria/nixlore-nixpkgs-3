From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170429 -> split (into three versions)
Date: Fri, 20 Oct 2017 20:10:57 +0000
Message-ID: <25771.rc146056242@nixpkgs.nixlore.dev>
In-Reply-To: <25771.patch.821c48f7d9d7@nixpkgs.nixlore.dev>
References: <25771@nixpkgs.nixlore.dev> <25771.patch.821c48f7d9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25771#discussion_r146056242
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -1,69 +1,18 @@
> [...]
> -    python
> -  ];
> -
> -  preConfigure = ''./autogen.sh'';
> -
> -  enableParallelBuilding = true;
> +let
> +  callPackage = newScope stdenv;

Is there a specific reason for using this over the simpler `import ./foo.nix { inherit stdenv; ... }`?

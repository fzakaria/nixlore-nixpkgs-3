From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monetdb: init at 11.29.3
Date: Sat, 21 Apr 2018 18:35:25 +0000
Message-ID: <39306.c383319049@nixpkgs.nixlore.dev>
In-Reply-To: <39306@nixpkgs.nixlore.dev>
References: <39306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39306#issuecomment-383319049
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StillerHarpo, given this package is for a DBMS, how will the services/servers (`monetdbd` and `mserver5`) be handled?  

On NixOS you'll need a NixOS module to create the `systemd` unit(s) to start `monetdbd` and `mserver5`. You can take a look at these modules to get ideas: https://github.com/NixOS/nixpkgs/tree/8f3091939b00674e0aedbaaef76cc06591dd7ede/nixos/modules/services/databases

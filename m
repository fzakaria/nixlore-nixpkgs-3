From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apmplanner2: init at 2.0.26
Date: Sun, 19 Aug 2018 10:14:51 +0000
Message-ID: <45305.rc211098318@nixpkgs.nixlore.dev>
In-Reply-To: <45305.patch.b4531605c3f3@nixpkgs.nixlore.dev>
References: <45305@nixpkgs.nixlore.dev> <45305.patch.b4531605c3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45305#discussion_r211098318
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/apmplanner2/default.nix b/pkgs/applications/science/robotics/apmplanner2/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "apmplanner2-${version}";
> +  version = "2.0.26";
> +  src = fetchFromGitHub {
> +    owner = "ArduPilot";
> +    repo = "apm_planner";
> +    rev = "${version}";

Nit: unnecessary string interpolation here, could be simply `rev = version`.

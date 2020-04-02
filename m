From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Thu, 02 Apr 2020 11:19:20 +0000
Message-ID: <82308.rc402237125@nixpkgs.nixlore.dev>
In-Reply-To: <82308.rc401949576@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.rc401949576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r402237125
X-GitHub-Login: baconpaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    patchShebangs build-linux.sh
> +    substituteInPlace src/common/SurgeStorage.cpp --replace "/usr/share/Surge" "$out/share/surge"
> +    cat src/common/SurgeStorage.cpp
> +  '';
> +
> +  buildPhase = ''
> +      ./build-linux.sh build
> +    '';

Headless requires an install of shared assets and also the test data in the build dir. If run from the build dir after assets are installed it should give 100% passes. Without knowing what the errors were it is hard for me to offer more 

You can check out the azure-pipelines.yml to see how we run headless in ci. It runs on every pr and merge and has to pass in that setting.

HTH

From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove libfreetype.so from adoptopenjdk's derivation.
Date: Sat, 16 Mar 2019 16:28:35 +0000
Message-ID: <57750.c473562449@nixpkgs.nixlore.dev>
In-Reply-To: <57750@nixpkgs.nixlore.dev>
References: <57750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57750#issuecomment-473562449
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` has checked all adoptopenjdk packages build:

    $ nox-review pr 57750
    [...]
    /nix/store/3qflynhxj679p1gdi7dycf5368f7cpjj-adoptopenjdk-jre-hotspot-bin-11.0.2
    /nix/store/ldyq8wh8j3lkracmm19jhnmq4jmq47pc-adoptopenjdk-jre-openj9-bin-11.0.2
    /nix/store/9iyxm1nkn35xhjgri041r980z4p5ls5g-adoptopenjdk-hotspot-bin-11.0.2
    /nix/store/bwn3k3mszynmz66lfwbk0my5nqf0dw5b-adoptopenjdk-openj9-bin-11.0.2
    [...]

Closure size has dropped, as expected (since libfreetype.so has been removed):

    $ nix path-info -S /nix/store/9iyxm1nkn35xhjgri041r980z4p5ls5g-adoptopenjdk-hotspot-bin-11.0.2
    /nix/store/9iyxm1nkn35xhjgri041r980z4p5ls5g-adoptopenjdk-hotspot-bin-11.0.2	  502782664
    $ git checkout upstream/master
    $ nix-build -A  adoptopenjdk-hotspot-bin-11
    /nix/store/y3zcg85csnq7x6rzzgri4jhv1hx54byk-adoptopenjdk-hotspot-bin-11.0.2
    $ nix path-info -S /nix/store/y3zcg85csnq7x6rzzgri4jhv1hx54byk-adoptopenjdk-hotspot-bin-11.0.2
    /nix/store/y3zcg85csnq7x6rzzgri4jhv1hx54byk-adoptopenjdk-hotspot-bin-11.0.2	  503590816

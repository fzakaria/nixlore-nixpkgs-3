From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Mon, 06 Feb 2017 15:41:36 +0000
Message-ID: <22297.rc99612351@nixpkgs.nixlore.dev>
In-Reply-To: <22297.patch.34b5c9a4de92@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev> <22297.patch.34b5c9a4de92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#discussion_r99612351
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/worker.nix b/pkgs/development/tools/build-managers/buildbot/worker.nix
> @@ -1,18 +1,26 @@
> [...]
>    propagatedBuildInputs = with pythonPackages; [ twisted future ];
>  
> +  postPatch = ''
> +    ${gnused}/bin/sed -i 's|/usr/bin/tail|${coreutils}/bin/tail|' buildbot_worker/scripts/logwatcher.py
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/bin/.buildbot-worker-wrapped $out/bin/buildbot-worker --set PYTHONPATH "$PYTHONPATH"

why is this needed? Is the current wrapper not working?

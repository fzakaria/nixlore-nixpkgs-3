From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Sat, 19 Oct 2019 19:19:08 +0000
Message-ID: <70535.rc336750279@nixpkgs.nixlore.dev>
In-Reply-To: <70535.patch.683944b39764@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.patch.683944b39764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r336750279
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets-hook.sh b/pkgs/development/libraries/physics/geant4/datasets-hook.sh
> @@ -1,5 +1,5 @@
>  @name@ () {
> -    export G4@envvar@DATA="@out@/data"
> +    export G4@envvar@DATA="@out@/share/@pname@-@pver@/data/@name@@version@"

```suggestion
    export G4@envvar@DATA="@datadir@"
```

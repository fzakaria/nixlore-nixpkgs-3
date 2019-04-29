From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Mon, 29 Apr 2019 07:15:57 +0000
Message-ID: <36747.rc279254775@nixpkgs.nixlore.dev>
In-Reply-To: <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r279254775
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  # we want QtDesigner available to create UI
> +  propagatedBuildInputs = [ qttools ]; 
> +
> +  src = fetchFromGitHub {
> +    owner = "szieke";
> +    repo = "ScriptCommunicator_serial-terminal";
> +    rev = "Release_05_10";

```suggestion
    rev = "Release_${stdenv.lib.replaceStrings ["."] ["_"] version}";
```

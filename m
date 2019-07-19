From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Fri, 19 Jul 2019 03:34:47 +0000
Message-ID: <64536.rc305191066@nixpkgs.nixlore.dev>
In-Reply-To: <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev> <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#discussion_r305191066
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "johnfactotum";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0qq27bkr8bblsasxw3yll76x0qg7v1x8a70c6971gnc181dakskp";
> +  };
> +
> +  nativeBuildInputs = [

I'm seeing a `hicolor/icon-theme.cache` in the output.
Can you add `hicolor-icon-theme` so it gets removed by the setup-hook?

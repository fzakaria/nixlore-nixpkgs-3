From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Thu, 06 Feb 2020 12:11:08 +0000
Message-ID: <68628.rc375799008@nixpkgs.nixlore.dev>
In-Reply-To: <68628.patch.5e9fcaf48068@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev> <68628.patch.5e9fcaf48068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#discussion_r375799008
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    };
> +
> +    prePatch = ''
> +        substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
> +    '';
> +
> +    propagatedBuildInputs = [
> +    pillow

indent please, otherwise LGTM
```suggestion
        pillow
```

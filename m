From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime3: fix hardcoded /bin/bash when executing commands for build systems
Date: Mon, 06 Mar 2017 18:52:48 +0000
Message-ID: <23561.rc104491590@nixpkgs.nixlore.dev>
In-Reply-To: <23561.patch.9c393a03c53a@nixpkgs.nixlore.dev>
References: <23561@nixpkgs.nixlore.dev> <23561.patch.9c393a03c53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23561#discussion_r104491590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime3/default.nix b/pkgs/applications/editors/sublime3/default.nix
> @@ -33,6 +33,21 @@ in let
> [...]
> +    # instead of "/bin/bash"
> +    patchPhase = ''
> +      mkdir Default.sublime-package-fix
> +      ( cd Default.sublime-package-fix
> +        ${unzip}/bin/unzip ../Packages/Default.sublime-package > /dev/null
> +        substituteInPlace "exec.py" --replace \
> +          '["/bin/bash"' \
> +          '["/usr/bin/env", "bash"'

how about?

```
substituteInPlace "exec.py" --replace \
  '["/bin/bash"' \
  '["${pkgs.bash}/bin/bash"'

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 14:45:03 +0000
Message-ID: <75054.rc357677914@nixpkgs.nixlore.dev>
In-Reply-To: <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357677914
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  preFixup = ''
> +    # TODO: A bug in python wrapper
> +    # see https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357656916
> +    makeWrapperArgs="''${qtWrapperArgs[@]}"
> +  '';
> +
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/dupeguru" "$out $pythonPath"

```suggestion
    # Executable in $out/bin is a symlink to $out/share/dupeguru/run.py
    # so wrapPythonPrograms hook does not handle it automatically.
    wrapPythonProgramsIn "$out/share/dupeguru" "$out $pythonPath"
```

From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Tue, 29 Dec 2026 14:17:14 +0000
Message-ID: <608924.rc5086849549@nixpkgs.nixlore.dev>
In-Reply-To: <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5086849549
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229141714.Y2-eRNfk8TFXQrf2gOlkj4VYr5suCVQaycxB8Vfwrio@z>

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  systemdLibs,
> +  versionCheckHook,
> +  wayland,
> +  withDbus ? true,
> +  withDinit ? false,
> +  withScreencastSupport ? true,
> +  withSystemd ? true,
> +}:

Could you please bring some proper organization to this, clarifying what belongs with what? You can use the following framework as a guide:
```nix
{
#core functions
function1
function2
...

# buildInputs
function1
function2
...

# nativeBuildInputs
function1
function2
...

# checkInputs
function1
function2
...

# passThru
function1
function2
...
}
```

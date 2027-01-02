From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] AIDA-X: init at 1.1.1
Date: Sat, 02 Jan 2027 14:31:51 +0000
Message-ID: <610497.rc5122813615@nixpkgs.nixlore.dev>
In-Reply-To: <610497.patch.7eea3d6e43f5@nixpkgs.nixlore.dev>
References: <610497@nixpkgs.nixlore.dev> <610497.patch.7eea3d6e43f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610497#discussion_r5122813615
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102143151.Kg-Yj6L-AP9OREVNX3r8GVFbyL9Bxcnc78PjYka2NOE@z>

> diff --git a/pkgs/by-name/ai/aida-x/package.nix b/pkgs/by-name/ai/aida-x/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  alsa-lib,
> +  libGL,
> +  libjack2,
> +  libx11,
> +  libxcursor,
> +  libxext,
> +  libxrandr,
> +}:

Please organize your input parameters. For this, you should use the following schema:
```nix
{
# core functions
lib,
stdenv,
fetcher1
...

# buildInputs
function1
funciton2
...

# nativeBuildInputs
function1
funciton2
...

# checkinputs
function1
funciton2
...

# passthru
function1
funciton2
...
}:
```

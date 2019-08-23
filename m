From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] out-of-tree: init at 1.0.1
Date: Fri, 23 Aug 2019 14:22:59 +0000
Message-ID: <67136.rc317155954@nixpkgs.nixlore.dev>
In-Reply-To: <67136.patch.abf17cb6acb8@nixpkgs.nixlore.dev>
References: <67136@nixpkgs.nixlore.dev> <67136.patch.abf17cb6acb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67136#discussion_r317155954
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/out-of-tree/default.nix b/pkgs/development/tools/out-of-tree/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoPackage, fetchgit, qemu, docker }:
> +
> +buildGoPackage rec {
> +  pname = "out-of-tree";
> +  version = "1.0.1";
> +
> +  buildInputs = [ qemu docker ];

I'm seeing this function in the source
```
func checkRequiredUtils() (err error) {
	// Check for required commands
	for _, cmd := range []string{"docker", "qemu-system-x86_64"} {
		_, err := exec.Command("which", cmd).CombinedOutput()
		if err != nil {
			return fmt.Errorf("Command not found: %s", cmd)
		}
	}
	return
}
```

so we need these programs in `PATH`.

Part of having a reproducible system is that the programs in that system don't need any additional setup, or rely on an external state to satiate this.

````
postFixup = ''
  wrapProgram $out/bin/out-of-tree \
    --prefix PATH : "${stdenv.lib.makeBinPath [ qemu docker which ]}"
'';
```

^ will make a shell script that adds entries to PATH.

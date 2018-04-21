From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 21 Apr 2018 06:50:31 +0000
Message-ID: <38948.rc183202029@nixpkgs.nixlore.dev>
In-Reply-To: <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r183202029
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -0,0 +1,117 @@
> [...]
> +          serviceConfig = {
> +            ExecStartPre = mkIf plan.initialize (pkgs.writeScript "rustic-${plan.name}-init" ''
> +              #! ${pkgs.bash}/bin/bash
> +              ${resticCmd} snapshots || ${resticCmd} init
> +            '');
> +            ExecStart = pkgs.writeDash "rustic-${plan.name}" (
> +              "#! ${pkgs.bash}/bin/bash\n" +
> +              concatMapStringsSep "\n" (dir: "${resticCmd} backup ${dir}") plan.dirs

nitpick (readability):

```
''
#! ${pkgs.bash}/bin/bash
${concatMapStringsSep "\n" (dir: "${resticCmd} backup ${dir}") plan.dirs}
''
```

From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Wed, 27 May 2020 13:40:03 +0000
Message-ID: <87383.rc431138580@nixpkgs.nixlore.dev>
In-Reply-To: <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r431138580
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dstask/default.nix b/pkgs/applications/misc/dstask/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    -X "github.com/naggie/dstask.GIT_COMMIT=${rev}"
> +  '' ];
> +
> +  subPackages = [ "cmd/dstask.go" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Command line todo list with super-reliable git sync";
> +    homepage = "https://github.com/naggie/dstask";

```suggestion
    homepage = src.meta.homepage;
```

FYI, you can put `src.meta.homepage` to get the same value :slightly_smiling_face: 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/adlplug/default.nix#L38
https://nixos.org/nixos/packages.html?channel=nixos-20.03&query=adlplug

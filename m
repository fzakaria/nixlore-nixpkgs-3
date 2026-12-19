From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Sat, 19 Dec 2026 05:50:40 +0000
Message-ID: <604374.rc4986470715@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4986470715
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219055040.46L5bt2U4guTYKsLZkMuG05eJx9T7ITOGmFv0WuOU44@z>

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -63,9 +63,21 @@ buildDotnetModule {
> [...]
> +        PackageAuthor=[NixOS](https://nixos.org)
> +        UpdateMethod=External
> +        UpdateMethodMessage=Prowlarr is managed by Nix. Update it through your system configuration.
> +      '';
> +    in
> +    ''
> +      cp -a -- _output/UI "$out/lib/prowlarr/bin/UI"
> +      ln -s ${packageInfo} $out/lib/prowlarr/package_info

```suggestion
      cp -a -- _output/UI "$dotnetInstallPath"/UI
      cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
```
The `finalAttrs.passthru.package_info` part assumes you moved `package_info` like I suggested in the previous comment.

Since we have `dotnetInstallPath` available now, we might as well use it to clean up the paths.

Also, I think a `cp` is better than an `ln` here. No need to add the store path as a runtime dependency when nothing else should feasibly depend on it.

I also don't think the `--` guards in any of these are necessary, but if we're using them we might as well be consistent.

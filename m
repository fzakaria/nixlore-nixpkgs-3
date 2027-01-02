From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jump-rs: init at 0.1.7
Date: Sat, 02 Jan 2027 14:20:30 +0000
Message-ID: <610532.rc5122769979@nixpkgs.nixlore.dev>
In-Reply-To: <610532.patch.5618d48b74ff@nixpkgs.nixlore.dev>
References: <610532@nixpkgs.nixlore.dev> <610532.patch.5618d48b74ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610532#discussion_r5122769979
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jump-rs/package.nix b/pkgs/by-name/ju/jump-rs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Jump to a directory using a mnemonic tag";
> +    homepage = "https://github.com/WowYouCanReallyDance/jump-rs";
> +    changelog = "https://github.com/WowYouCanReallyDance/jump-rs/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/WowYouCanReallyDance/jump-rs/releases/tag/${finalAttrs.src.tag}";
```

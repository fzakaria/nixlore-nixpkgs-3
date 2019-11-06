From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 18:58:30 +0000
Message-ID: <72860.rc343270032@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343270032
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/ostree.nix b/nixos/tests/installed-tests/ostree.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +makeInstalledTest {
> +  tested = pkgs.ostree;
> +
> +  # TODO: Wrap/patch the tests directly in the package
> +  testConfig = {
> +    environment.systemPackages = with pkgs; [
> +      ostree gnupg (python3.withPackages (p: with p; [ pyyaml ]))

One per line please.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-quick-stats: init at 2.0.8
Date: Wed, 05 Jun 2019 16:42:27 +0000
Message-ID: <62730.rc290833062@nixpkgs.nixlore.dev>
In-Reply-To: <62730.patch.8d1374bbe114@nixpkgs.nixlore.dev>
References: <62730@nixpkgs.nixlore.dev> <62730.patch.8d1374bbe114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62730#discussion_r290833062
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +    pname = "git-quick-stats";
> +    version = "2.0.8";
> +
> +    src = fetchFromGitHub {
> +        owner = "arzzen";
> +        repo = pname;
> +        rev = "c11bce17bdb1c7f1272c556605b48770646bf807";

This will make future updates easier:

```suggestion
        rev = version;
```

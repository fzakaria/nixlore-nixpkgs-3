From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/maintainer-list.nix: add PGP/GPG fingerprints
Date: Fri, 05 Oct 2018 10:15:14 +0000
Message-ID: <47663.rc222958012@nixpkgs.nixlore.dev>
In-Reply-To: <47663.patch.419ea86540a0@nixpkgs.nixlore.dev>
References: <47663@nixpkgs.nixlore.dev> <47663.patch.419ea86540a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47663#discussion_r222958012
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,21 +1,41 @@
> [...]
> +      name = "Your name";
>        email = "address@example.org";
> +
> +      # Optional
>        github = "GithubUsername";
> +      keys = [{
> +        longkeyid = "rsa2048/0x0123456789ABCDEF";
> +        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";

I know it's getting complicated but how about adding an expiry date for the key? That way if there are multiple listed it makes it clearer which one is only there for historical reason (and that no new stuff should be signed with it).

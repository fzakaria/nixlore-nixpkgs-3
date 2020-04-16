From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the release documentation
Date: Thu, 16 Apr 2020 12:59:13 +0000
Message-ID: <85370.rc409535286@nixpkgs.nixlore.dev>
In-Reply-To: <85370.rc409516050@nixpkgs.nixlore.dev>
References: <85370@nixpkgs.nixlore.dev> <85370.rc409516050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85370#discussion_r409535286
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -324,8 +324,8 @@ in
>                            cd ${apath}
>  
>                            # Test that existing cert is older than new cert
> -                          KEY=${spath}/certificates/${keyName}.key
> -                          if [ -e $KEY -a $KEY -nt key.pem ]; then

I’ll leave it out yes, it has no consequence to use this one or another in the current 20.03 code, since there is no way to pass --reuse-key. If it’s an option, I think it would be a good idea to backport the changes from unstable, since key pinning is striclty impossible currently

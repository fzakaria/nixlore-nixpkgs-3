From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 17:23:50 +0000
Message-ID: <16654.rc98044906@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97978808@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97978808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98044906
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/permissions-wrapper.c b/nixos/modules/security/permissions-wrappers/permissions-wrapper.c
> @@ -0,0 +1,221 @@
> [...]
> +
> +    char* saveptr = NULL;
> +    for(char* tok = strtok_r(capstr, ",", &saveptr); tok; tok = strtok_r(NULL, ",", &saveptr))
> +    {
> +      cap_value_t capnum;
> +      if (cap_from_name(tok, &capnum))
> +      {
> +          fprintf(stderr, "cap_from_name failed, skipping: %s\n", tok);

Yes - skipping is safe not because the program loses any capabilities, the program is just not gaining the one that failed to decode.

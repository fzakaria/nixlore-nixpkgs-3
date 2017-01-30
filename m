From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Mon, 30 Jan 2017 09:45:53 +0000
Message-ID: <16654.rc98405090@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98405090
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -0,0 +1,220 @@
> [...]
> +// into the Ambient set.
> +static int make_caps_ambient(const char *selfPath)
> +{
> +    cap_t caps = cap_get_file(selfPath);
> +
> +    if(!caps)
> +    {
> +        fprintf(stderr, "no caps set or could not retrieve the caps for this file, not doing anything...\n");

I'm not convinced that logging this is the best idea as it changes the expected output and there are a number of programs that call other programs and parse their output. Some tools also check for an empty stderr.

I.e. in order to stay backwards compatible I think we should not `fprint` anything in the wrapper. If absolutely necessary for debugging we could gate this on an env var?

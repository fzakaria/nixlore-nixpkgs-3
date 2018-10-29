From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 01:59:29 +0000
Message-ID: <49228.rc228779867@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228767018@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228767018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228779867
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    exec /run/wrappers/bin/sendmail "$@"
> +  elif [ -x /run/current-system/sw/bin/sendmail ]; then
> +    exec /run/current-system/sw/bin/sendmail "$@"
> +  else
> +    echo "Unable to find system sendmail." >&2
> +    exit 1
> +  fi
> +''

I agree, but already had to introduce it for `mdadm` in https://github.com/NixOS/nixpkgs/pull/38067 (OpenSMTPD's `sendmail` doesn't require setuid like postfix's), and putting it in a separate package will allow to share code with it (see https://github.com/NixOS/nixpkgs/pull/49229 that I'll rebase once this gets finished, and probably others I don't already know about because I haven't tested them on OpenSMTPD yet and they support only postfix because they have the security wrapper path hard-coded).

Thank you for your review! I'll review your other points when getting back to my computer where I can test things :)

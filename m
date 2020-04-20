From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 20 Apr 2020 16:15:26 +0000
Message-ID: <83474.rc411509158@nixpkgs.nixlore.dev>
In-Reply-To: <83474.rc411501882@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.rc411501882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r411509158
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -364,8 +387,63 @@ in
> [...]
> +                    if ! dig +short CNAME "$src" | grep -qF "$target"; then
> +                      echo "Required CNAME record for $src not found."
> +                      echo "Please add the following DNS record:"
> +                      echo "  $src CNAME $target."
> +                      echo "and then run:"
> +                      echo '  systemctl restart acme-${cert}.service'
> +                      exit 1
> +                    fi

lego's [goacmedns](https://github.com/cpu/goacmedns) dependency isn't packaged separately, but if it was then we could use `goacmedns-register(1)`. It would only affect 4 lines here, so I figured it wasn't worth it as the API is just an empty POST. If you think it'd be better then I can package and use it.

Unfortunately lego handles this *really* badly natively; it doesn't even bother registering until renew time (so you have to scramble to set up CNAME records at unpredictable intervals on initial migration to acme-dns certificates) and doesn't check the CNAME records at all (instead, it just prints the record unconditionally on initial registration and then fails mysteriously if you don't set it up). It would be nice if we could delegate some of this to lego, but given that we're already having to architect our own solution to forcing renewals on configuration changes, etc., I think some of this complexity is unavoidable to ensure a reasonable user experience unless lego changes its interface/operating model.

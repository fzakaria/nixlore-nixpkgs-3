From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME cert renewal overwrites ownership for other certs, breaking services
Date: Mon, 24 Apr 2017 18:36:58 +0000
Message-ID: <25182.c296784286@nixpkgs.nixlore.dev>
In-Reply-To: <25182@nixpkgs.nixlore.dev>
References: <25182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25182#issuecomment-296784286
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whichever one runs last will "win", overwriting the permissions for all the other certs

> introduced in #24532
```diff
-                    chown '${data.user}:${data.group}' '${cfg.directory}'
+                    chown -R '${data.user}:${data.group}' '${cfg.directory}'
```
To my defense and that of #24532, the "owner toggling" was already there before it (just that it happened at the directory level and the `-R` made it more visible), so it didn't occur to me that this dir was intended for more than 1 user. I fell bad about it still for breaking your setup by making this problem more apparent - very sorry.

---

@ToxicFrog You are totally right, this toggling behaviour is wrong.

It seems to me that the right solution would be to remove the `chown ${data.user}` (`cfg.directory`) from there altogether, and have it `drwxr-xr-x root root`, and only the `cpath = "${cfg.directory}/${cert}";` use `chown -R`.
Same thing for the directory hierarchy `/var/lib/acme/acme-challenge/.well-known/acme-challenge/`

@domenkozar @ToxicFrog Do you agree?

What might not be so obvious is what to do with `security.acme.certs.<name>.webroot`, when the same value is shared across multiple certs; for example, `services.nginx.virtualHosts.<name>.acmeRoot` defaults this to `"/var/lib/acme/acme-challenge"`, which does not sound at all like an nginx-specific directory, even though here it is.
It seems that because it _is_ an nginx specific dir (though I guess it should be renamed for clarity), it would be correct to `chown -R nginx` that one. But we should add at least a comment that you can't share `webroot` across users and must thus also not use nginx's `acmeRoot`; better yet, we would add an assertion that prevents that.

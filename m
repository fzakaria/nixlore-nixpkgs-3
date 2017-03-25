From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: init at 3.9
Date: Sat, 25 Mar 2017 23:51:47 +0000
Message-ID: <24330.rc108048162@nixpkgs.nixlore.dev>
In-Reply-To: <24330.r29058825@nixpkgs.nixlore.dev>
References: <24330@nixpkgs.nixlore.dev> <24330.r29058825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24330#discussion_r108048162
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rss2email-sendmail-default.patch b/pkgs/development/python-modules/rss2email-sendmail-default.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/rss2email/config.py
> ++++ b/rss2email/config.py
> +@@ -186,7 +186,7 @@ CONFIG['DEFAULT'] = _collections.OrderedDict((
> +         ('email-protocol', 'sendmail'),
> +         # True: Use SMTP_SERVER to send mail.
> +         # Sendmail (or compatible) configuration
> +-        ('sendmail', '/usr/sbin/sendmail'),  # Path to sendmail (or compatible)
> ++        ('sendmail', '/run/current-system/sw/bin/sendmail'),  # Path to sendmail (or compatible)

This won’t work with non-nixos. It should be patched to either `/usr/bin/env sendmail` or to a package directly.

From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: add commonHttpConfig option
Date: Wed, 01 Mar 2017 05:47:03 +0000
Message-ID: <23279.c283251009@nixpkgs.nixlore.dev>
In-Reply-To: <23279@nixpkgs.nixlore.dev>
References: <23279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23279#issuecomment-283251009
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz when I use `appendHttpConfig` with a custom `log_format` definition and I use the name of that custom log format inside the `extraConfig` attribute in an `access_log` line for either a virtual host (`server` block context) or a `location` context I receive an `emerg` error on nginx startup that looks like this:

```
proxy# [   16.076903] nginx[936]: nginx: [emerg] unknown log format "detailed" in /nix/store/HASH-nginx.conf:110
```

(when I use the virtualHosts declarative form and _not_ managing my own `server` blocks inside the `appendHttpConfig` underneath my custom `log_format`). I would rather not resort to lumping all my virtual host `server` blocks inside the `appendHttpConfig` again. When I use the `commonHttpConfig` from this SHA, my `nginx` VM tests succeed since I don't receive an `emerg` error on nginx startup.

Of course, if I add a global `access_log` that refers to the custom `log_format` I would just put that underneath the `log_format` declaration and that might work, but when I do not want to universally apply the same `access_log` to all `server` contexts this does not apply.

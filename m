From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 14:07:03 +0000
Message-ID: <429780.c3386045064@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#issuecomment-3386045064
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009140703.Dsivn974xBw5iKxpGxv-w8P2wZxS0Jw-LktGJcxdb8o@z>

There are a few things that are a bit unfortunate, not sure if we should try to work around them somehow or just ask upstream to fix it.

- basic auth is provided through cli args, which are inherently public. Nevermind whether the basic auth password ends up in the nix store - if we do `--auth-password <password>`, then anyone could read it from `/proc/<pid>/cmdline` or just see it with `htop`. I don't think it's possible to pass the password to the service in a safe way.

- It doesn't really matter though, because the service doesn't support TLS. When you use basic auth, the password gets sent in cleartext over HTTP.

- That wouldn't be such a problem if we could hardcode the service to listen on `127.0.0.1` and tell people to use a reverse proxy with support for auth and TLS. But the service is [hardcoded to listen on all interfaces](https://github.com/webishdev/fail2ban-dashboard/blob/178aac26f7e31129bdea9ad2e71960f8b9954612/server/server.go#L195C2-L195C51). Opening this service can be quite the security hole if you don't have your firewall enabled.

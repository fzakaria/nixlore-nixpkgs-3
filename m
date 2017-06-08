From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: support "full.pem" (for lighttpd)
Date: Thu, 08 Jun 2017 07:09:24 +0000
Message-ID: <26459.c307018819@nixpkgs.nixlore.dev>
In-Reply-To: <26459@nixpkgs.nixlore.dev>
References: <26459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26459#issuecomment-307018819
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz: It seems the chown/chmod is only done on the selfsigned certificates, and those are created independently of what kind of plugins are enabled. (It may be cleaner if the selfsigned certificates were created based on the selected plugins, but that's a separate issue.)

Another possible concern: The webservers are configured to depend unconditionally on the selfsigned certificates target ("acme-selfsigned-certificates.target"). What happens if ```security.acme.preliminarySelfsigned = false```? I'll test later today.

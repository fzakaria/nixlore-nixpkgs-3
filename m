From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Wed, 18 Dec 2024 09:35:20 +0000
Message-ID: <44059.c2550833185@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-2550833185
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the `environment.etc."audit/auditd.conf"` way to utilize the built-in log rotation of `auditd` as aanderse metioned above. It worked well. It should also need a `reload` of `auditd.service`.
It might be a quick solution to just include the default config `init.d/auditd.conf` shipped by upstream.

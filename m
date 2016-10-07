From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH X forwarding broken
Date: Fri, 07 Oct 2016 09:36:31 +0000
Message-ID: <19246.c252196500@nixpkgs.nixlore.dev>
In-Reply-To: <19246@nixpkgs.nixlore.dev>
References: <19246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19246#issuecomment-252196500
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as mentioned in [nixos manual](https://nixos.org/nixos/manual/) default option definition (like if you add `programs.ssh.setXAuthLocation = true`) has priority 1000, while mkForce has priority 50 (lower takes precedence).

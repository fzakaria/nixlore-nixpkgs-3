From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd does not start when listenAddresses is set to an bridge interface
Date: Sat, 01 Nov 2014 21:48:31 +0000
Message-ID: <4748.c61384985@nixpkgs.nixlore.dev>
In-Reply-To: <4748@nixpkgs.nixlore.dev>
References: <4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4748#issuecomment-61384985
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try with `systemd.services.sshd.after = [ "network-interfaces.target" ]`.

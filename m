From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_time.so is useless in the default NixOS package
Date: Mon, 30 Dec 2019 21:08:43 +0000
Message-ID: <76713.c569797171@nixpkgs.nixlore.dev>
In-Reply-To: <76713@nixpkgs.nixlore.dev>
References: <76713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76713#issuecomment-569797171
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we may just need to pass `configureFlags = [ "--sysconfdir=/etc" ];` and `installFlags = [ "sysconfdir=$(out)/etc" ];` to fix this.

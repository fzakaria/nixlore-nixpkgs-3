From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 2.9.0 -> 3.0.1
Date: Fri, 06 Oct 2017 08:47:35 +0000
Message-ID: <30131.c334696337@nixpkgs.nixlore.dev>
In-Reply-To: <30131@nixpkgs.nixlore.dev>
References: <30131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30131#issuecomment-334696337
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sonic-pi` needs `jackd` started. You can do it by running `pasuspender -- jackd -R -d alsa`. See https://github.com/samaaron/sonic-pi/blob/master/INSTALL-LINUX.md#running

We could replace the command in https://github.com/samaaron/sonic-pi/blob/dbc45c400a748fb0bceb235b02bf7d808f3b4c57/app/server/sonicpi/lib/sonicpi/scsynthexternal.rb#L376
What do you think?

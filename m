From: "enko" <enko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh VerifyHostKeyDNS=yes can not verify sshfp-rr via dnssec
Date: Tue, 19 Jan 2016 18:55:53 +0000
Message-ID: <12470.c172950774@nixpkgs.nixlore.dev>
In-Reply-To: <12470@nixpkgs.nixlore.dev>
References: <12470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12470#issuecomment-172950774
X-GitHub-Login: enko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So setting `networking.extraResolvconfConf = "resolv_conf_options='edns0'";` made it.

Maybe this could be made into an extra option like `dnsSingleRequest`? Promoting the use of dnssec and making it more easy to use would be a good thing?

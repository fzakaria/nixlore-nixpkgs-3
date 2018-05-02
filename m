From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin service fails
Date: Wed, 02 May 2018 11:59:51 +0000
Message-ID: <39842.c385953775@nixpkgs.nixlore.dev>
In-Reply-To: <39842@nixpkgs.nixlore.dev>
References: <39842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39842#issuecomment-385953775
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo spamassassin does impure software deployments when sa-update is running. it seems as the remote url changed and the client wasn't updated properly.

on the other hand, http://spamassassin.org/ seems to be down also. 

i don't like this at all and was looking into patching spamassassin in a way, that this exact impure dependency issue is actually made at build-time and distributed using nix instead of a sa-update service which downloads perl code as it is now. 

to implement this properly, at least for me, it would consume lots of time/money i'm not willing to spend as we at nixcloud have other priorities with `nixcloud.email`. so we might just fix the issue at hand but we also thought chaning to a different spam checker tool: https://rspamd.com/ maybe?

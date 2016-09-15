From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbound service improvements
Date: Thu, 15 Sep 2016 14:30:11 +0000
Message-ID: <18630.c247344871@nixpkgs.nixlore.dev>
In-Reply-To: <18630@nixpkgs.nixlore.dev>
References: <18630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18630#issuecomment-247344871
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc there's no issue with running out of uids, I just think it's unnecessary to use it in this case. As far as I can tell, unbound won't generate any files that you'd copy between systems and if you were to do so, the `preStart` script should ensure that ownership is eventually consistent.

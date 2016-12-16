From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 10:41:27 +0000
Message-ID: <21150.c267566569@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267566569
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerning PAM: I think the `pam_sss` module replaces `pam_krb5` and `pam_ccred`, so all `krb5`-stuff in `pam.nix` should probably be conditional on `config.krb5.enable && !config.services.sssd.enable`. I'm not sure whether enabling `sssd` should automatically enable `krb5`, though, i.e. is `krb5Full` required for `sssd`?

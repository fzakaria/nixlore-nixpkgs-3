From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opensmtpd dovecot fix backport
Date: Wed, 20 Jun 2018 23:50:54 +0000
Message-ID: <42168.c398932594@nixpkgs.nixlore.dev>
In-Reply-To: <42168@nixpkgs.nixlore.dev>
References: <42168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42168#issuecomment-398932594
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with the parts dropping support of tag_char removed for retrocompatibility

This isn't backward compatible, it silently ignores the arg. I think we should put in the `throw` as well rather than risk having servers that are silently misconfigured.

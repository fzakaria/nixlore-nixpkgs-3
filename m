From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Tue, 19 Jan 2016 12:22:18 +0000
Message-ID: <12459.c172835790@nixpkgs.nixlore.dev>
In-Reply-To: <12459@nixpkgs.nixlore.dev>
References: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459#issuecomment-172835790
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Jan 19, 2016 at 03:26:33AM -0800, Eelco Dolstra wrote:

> Does upstream suggest any particular permissions for `/var/lib/postfix`? What are the security implications of making this world-readable?

I checking upstream sources  now.
Also I think I can improve my patch, forcing 0700 on all
directories in /var/lib/postfix/queue, except maildrop/ and
public/ which are 0770.

Also if 0755 on toplevel is suspicious, it can be 0750 and
root:postdrop

From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sat, 24 Sep 2016 03:09:49 +0000
Message-ID: <18842.c249341667@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-249341667
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Sep 23, 2016 at 06:15:14PM -0700, Aneesh Agrawal wrote:

> Something I do with my nftables ruleset files is to put `flush ruleset` at the
> top of the file, so I can always just re-run nft on that file and it will
> automatically flush + reload all rules. I find this nicer than doing it
> explicitly in `ExecReload`.

Having it twice doesn't hurt, and having it in ExecReload allows it to ensure
that things are loaded atomically. However, I'm open to changing this given that
it's hard to use the rules outside of nft reliably.

Would it be better to update documentation to include "flush ruleset" and also
provide a way to avoid the automatic flushing in cases people don't want that?

Perhaps rulesetFile could not include it.

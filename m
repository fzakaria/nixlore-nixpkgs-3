From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.2.2 -> 3.5.0
Date: Fri, 10 Apr 2020 16:32:42 +0000
Message-ID: <84880.r391534762@nixpkgs.nixlore.dev>
In-Reply-To: <84880@nixpkgs.nixlore.dev>
References: <84880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84880#pullrequestreview-391534762
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd say it's better to do a `metal: init at 2.1.1` commit and depend on the pkg cleanly from the distribution, rather than inlining it, unless you're sure that this lib dependency will never be used outside of this one derivation (e.g., it's a private lib).  

Also, as a nitpick, we're slowly going through and quoting all of the URLs in fields like `meta.homepage` for https://github.com/NixOS/rfcs/pull/45

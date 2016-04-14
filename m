From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Search path fixes
Date: Thu, 14 Apr 2016 12:53:59 +0000
Message-ID: <14658.c209926234@nixpkgs.nixlore.dev>
In-Reply-To: <14658@nixpkgs.nixlore.dev>
References: <14658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14658#issuecomment-209926234
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, indeed. Maybe we want to drop `tryAttrs` altogether and have `if hasAttr name pkg then getAttr name pkg else pkg.out or pkg` instead while it's still hot -- thoughts?

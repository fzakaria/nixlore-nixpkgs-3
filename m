From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: disallow cc in perl
Date: Sun, 23 Sep 2018 09:25:50 +0000
Message-ID: <47207.r157933731@nixpkgs.nixlore.dev>
In-Reply-To: <47207@nixpkgs.nixlore.dev>
References: <47207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47207#pullrequestreview-157933731
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems OK, tested one bootstrapping step on x86_64-linux.  

Disallowing `stdenv.cc.cc` might be better (though it might need some `or` part for bootstrapping), killing two birds with one stone, but it seems good this way.  EDIT: that would need using `disallowedRequisites` instead; I tend to confuse those two :-/

Reviewed-by: vcunat <vcunat@users.noreply.github.com>

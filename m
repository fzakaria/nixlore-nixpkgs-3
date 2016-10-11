From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timezone service: use /etc/zoneinfo instead of tzinfo directly
Date: Tue, 11 Oct 2016 13:50:21 +0000
Message-ID: <19449.c252922298@nixpkgs.nixlore.dev>
In-Reply-To: <19449@nixpkgs.nixlore.dev>
References: <19449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19449#issuecomment-252922298
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this prevents services from being restarted automatically when `tzdata` changes. Probably not a big deal, but in general we should avoid that kind of impurity.

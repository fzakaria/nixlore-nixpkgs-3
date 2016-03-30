From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Wed, 30 Mar 2016 07:28:08 +0000
Message-ID: <10851.c203289266@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-203289266
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, looking at this bit `lib.foldTree lib.and true`:
- computing conjunction over a big list is best done strictly and from the left, i.e. `foldl'`, IMO;
- we have `lib.all` that should be redirected to a builtin ;-).

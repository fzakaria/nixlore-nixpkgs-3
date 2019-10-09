From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inxi: enable json output
Date: Wed, 09 Oct 2019 14:28:51 +0000
Message-ID: <70836.c540026898@nixpkgs.nixlore.dev>
In-Reply-To: <70836@nixpkgs.nixlore.dev>
References: <70836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70836#issuecomment-540026898
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dguibert thanks for your PR! :) Are you ok with my minor change?

Only one of both packets is required (OR) and `inxi --recommends` states the following:
> For json export Cpanel::JSON::XS is  preferred over JSON::XS.

I also removed `$out/${perlPackages.perl.libPrefix}` as it currently doesn't exist, but of course it doesn't really hurt either.

(Edit: And just to note it here: I kept `with perlPackages` in case we'll add more packages later but it isn't required anymore.)

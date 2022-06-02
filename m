From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Thu, 02 Jun 2022 09:19:46 +0000
Message-ID: <53458.c1144640686@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-1144640686
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is unfortunate.

Right now we place utility functions into _module.args.utils, and this happens across several modules (split across several git repositories, even). This change breaks this ability and likely affects more users that haven't started migrating yet.

Could we perhaps change to a submodule with freeformType undefined, such that individual options like `name` can pick their suitable merge strategy?

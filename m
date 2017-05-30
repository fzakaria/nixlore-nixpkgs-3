From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Tue, 30 May 2017 08:31:37 +0000
Message-ID: <25898.c304810717@nixpkgs.nixlore.dev>
In-Reply-To: <25898@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#issuecomment-304810717
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the mailing list:
> As an example, `openstackclient` needs a version of the `requests`
library which is older than our `pythonPackages.requests`. We then need
to add another version but we don't want to mix different versions in
the python packages set (to avoid conflicts). In this context, it seems
the only way to bring `openstackclient` was to provide its dependencies
as 'private' dependencies.

If you just need a single (or a few) different dependencies, then its quite straigthforward.
You can define this version in your openstackclient expression, and override the python.pkgs package set to use that version.

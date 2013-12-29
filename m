From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: re-do schema generation
Date: Sun, 29 Dec 2013 17:21:44 +0000
Message-ID: <1391.c31320914@nixpkgs.nixlore.dev>
In-Reply-To: <1391@nixpkgs.nixlore.dev>
References: <1391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1391#issuecomment-31320914
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 29 2013, Bjørn Forsman wrote:

> What happens if evince uses the schema file from nm-applet or the
> other way around? If this is not an issue, I think this pull, with the
> addition of meta.priority = some-non-default-value, sounds like a good
> fix. Right?

if it would be used by the other, the error would be the same as not
having the schema at all. BUT it's still a fix, because due to the
wrapper setting XDG_DATA_DIR the schemas are searched for directly in
the nix store anyway. and so whatever file is linked into the profile
doesn't matter at all.

so yes. setting meta.priority feels a bit wrong. but it is a working
fix. (i'm actually using something along those lines at the moment).

i'll update the pull request tonight.

cheers,
jonas

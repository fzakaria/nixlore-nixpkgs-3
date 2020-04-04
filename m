From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 1.17.3 -> 2.1.4
Date: Sat, 04 Apr 2020 08:35:16 +0000
Message-ID: <81442.c608996077@nixpkgs.nixlore.dev>
In-Reply-To: <81442@nixpkgs.nixlore.dev>
References: <81442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81442#issuecomment-608996077
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve done some more digging, but haven’t reached the bottom of this yet.

The bundle version switching logic [happens in rubygems][] (!!). When activating the “bundler” gem it will check for a Gemfile.lock (among other things) and use the version specified there. This logic will only apply to stubs that activate an ambient bundler like `${ruby}/bin/bundle` and `${redmine}/share/redmine/bin/bundle`. For the external bundler gem it has an explicit version as part of the activation in its bin stub so no version switching will take place. This applies to `${bundler}/bin/bundle`.

[happens in rubygems]: https://github.com/rubygems/rubygems/blob/abe08a56e242e118f25e4bbe5a9fe272b2e62afa/lib/rubygems/bundler_version_finder.rb#L72-L79

So to be compatible with version switching, we can provide both bundler 1.x and 2.x in the default `bundlerEnv` / `bundlerApp`, but this does introduce some potential for confusion since the bin stub scripts use their own method of activating bundler. Making this change locally I verify that redmine will activate bundler 1 (which immediately breaks).

I’ll keep digging.

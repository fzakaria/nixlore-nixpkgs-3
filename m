From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Fri, 22 Jan 2021 16:28:21 +0000
Message-ID: <76484.c765529931@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-765529931
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the currently outstanding issues that would have to be fixed?

In the branch I shared, I added a profdata attribute which is used to supply the PGO profile for the corresponding Firefox version. It works but is probably not the right way to do things. For one, the PGO profile is different per platform yet this is not obvious since the meta attribute says `lib.platforms.unix` which includes Darwin. I understand that Darwin builds are broken so it is not that big of an issue but I would still prefer that profdata attribute/PGO profile is more obviously dependent on the platform. That being said I am not sure what is the best way to go about doing this.

Another issue is maintenance, I take that those who keep Firefox up to date rely on using the updateScript feature. I do not want to create a burden on the maintainers to manually fetch the PGO profiles or drastically change their workflow for keeping Firefox up to date. This means extending the updateScript feature to have knowledge about fetching the correct PGO profiles.

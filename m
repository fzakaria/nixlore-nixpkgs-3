From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL extension packaging could be improved
Date: Sun, 08 Apr 2018 16:58:04 +0000
Message-ID: <38616.c379565047@nixpkgs.nixlore.dev>
In-Reply-To: <38616@nixpkgs.nixlore.dev>
References: <38616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38616#issuecomment-379565047
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to throw out there that `postgresql100` is actually a total misnomer as an attribute name, too.

In the past, PostgreSQL had a `supermajor.major.minor` versioning system. Nixpkgs reflects this only using the naming scheme of `postgresql<supermajor><major>`. Point releases are not considered, as they have compatible on-disk formats and are simply bugfixes. Starting with v10, however, this changed to a `major.minor` versioning scheme. This means that 10.0 is the first release, 10.1 is the first patch release, 10.2 is the second patch release, etc... And `11.0` will be the next major release, and the first of the `11.x` series.

Thus, the set of PostgreSQL packages for version 10 and beyond should have the naming convention `postgresql<major>` and nothing else. So we should really rename `postgresql100` to `postgresql10`, and make sure for 11 it's only ever `postgresql11`...

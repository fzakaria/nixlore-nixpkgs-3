From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generate hoogle databases beside HTML haddock documentation for Haskell packages
Date: Wed, 05 Feb 2014 22:31:18 +0000
Message-ID: <1674.c34263563@nixpkgs.nixlore.dev>
In-Reply-To: <1674@nixpkgs.nixlore.dev>
References: <1674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1674#issuecomment-34263563
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it can.

The process is the following:
- haddock generates a .txt database of all the functions.  This txt is actually meaningful in itself, it's easier to grep than HTML and very nice,
- this txt is then used by hoogle to generate databases.

Once you have the .txt in every package, you still need hoogle to generate the binary merged, indexed, searchable database, but I think that's not an issue, because if someone wants to use hoogle from the command line, she will have hoogle in the command line :)

So as a first enabler we only need this patch to have the txts.  I tested it with some packages and it didn't cause any issues, but of course I can't guarantee that it will build the whole of nixpkgs, but we should try!

As a second step once we have the .txts, we should extend ghcWithPackages to optionally generate the hoogle database by requiring hoogle.  If I find the time, I will help implementing this.  Once this is done, we're better than any other distro currently, because they gather the different databases from the internet which means that the versions won't really match your installation and exact API.

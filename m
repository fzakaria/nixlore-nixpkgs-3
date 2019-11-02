From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 02 Nov 2019 14:29:28 +0000
Message-ID: <67664.c549048749@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#issuecomment-549048749
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would go for the `allowDatabaseFromOutside` approach, it should be easy enough to implement and doesn't get in the way of users that simply want to run the service locally.

I still wonder if you could use something like [munge](https://github.com/dun/munge/wiki/Man-7-munge): the database could continue using unix users as authentication but it would not be limited to local users. A shared secret between the two machines is needed but it would be optional.

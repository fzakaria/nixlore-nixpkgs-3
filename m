From: "DCPRevere" <DCPRevere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.16 -> 6.6.14
Date: Sat, 26 Aug 2017 08:35:54 +0000
Message-ID: <25983.c325103054@nixpkgs.nixlore.dev>
In-Reply-To: <25983@nixpkgs.nixlore.dev>
References: <25983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25983#issuecomment-325103054
X-GitHub-Login: DCPRevere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thank you very much for your addition! I found that it couldn't interact with the local directory such as is necessary when running `create` and the like, so I added two extra lines to fix this:
```
-v $(pwd):/workdir \
-w /workdir \
```
The first adds the working directory as a volume, and the second makes that directory the WORKDIR.

From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Fri, 07 Jul 2017 19:16:50 +0000
Message-ID: <27105.c313769676@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-313769676
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm my use case is the following:

I sometimes work on web services for which URI's are important, say it connects to socket at fixed address `foo.example.com`. CORS things, web clients and stuff. When I work offline on my laptop, I start corresponding services locally and add them to 127.0.0.1 line in /etc/hosts. This way whole system behaves exactly like on live/development environment, and I can hack it offline and/or with very fast feedback.

My specific problem is, that if I am connected to network with no Internet connection, accessing second /etc/hosts 127.0.0.1 line hangs. I do not know exactly how this works, but setting up /etc/hosts correctly  helps. (I may be missing or distorting some details, but it bugs me nevertheless).

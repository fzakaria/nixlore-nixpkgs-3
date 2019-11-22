From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Fri, 22 Nov 2019 08:18:01 +0000
Message-ID: <73097.c557436562@nixpkgs.nixlore.dev>
In-Reply-To: <73097@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#issuecomment-557436562
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch - I do, yes. I think the problem is that the `buildBazelPackage` tools remove `rules_cc`, which is now an external dependency and then can't be downloaded. There's also some issues with rules_go and [`x/net/nettest`](https://godoc.org/golang.org/x/net/nettest) that I'm trying to debug as well.

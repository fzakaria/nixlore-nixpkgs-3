From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox 65
Date: Tue, 29 Jan 2019 23:02:45 +0000
Message-ID: <54504.c458742527@nixpkgs.nixlore.dev>
In-Reply-To: <54504@nixpkgs.nixlore.dev>
References: <54504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54504#issuecomment-458742527
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Last year we had the case of a few weeks for a requirement to bump FireFox. That feels wrong.

Sure.

>The idea to "split" it could work. At the same time one could argue that using the bundled nss would work just as well for that case. Why even bother packaging the dependencies then?

Well, we split a lot of things for various reasons. The difference is a clear path to restoring convergence (hopefully without even any extra rebuilds)

>I am mostly worried about darwin and aarch64 rebuild speeds. We should not waste days(?) of recompiling everything that happend on a staging branch just because amd64 is sufficiently fast right now.

From the point of view of combining rebuilds, staging sounds more promising target for the full nss upgrade, or am I missing something?

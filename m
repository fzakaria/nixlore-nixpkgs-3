From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 6.9p1 -> 7.1p2
Date: Mon, 18 Jan 2016 11:06:43 +0000
Message-ID: <12411.c172498923@nixpkgs.nixlore.dev>
In-Reply-To: <12411@nixpkgs.nixlore.dev>
References: <12411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12411#issuecomment-172498923
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, we don't need to regenerate host keys because by default there are RSA keys which are still reasonably secure. The problem is that the SSH client previously preferred DSS keys which were then stored in the user's known_hosts. The only solution would be deleting this file oder remove legacy host keys one by one with `ssh-keygen -R`. AFAIK this can't be automated trivially.

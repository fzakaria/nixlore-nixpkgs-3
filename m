From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient module: fix module
Date: Tue, 24 Feb 2015 03:50:10 +0000
Message-ID: <6448.c75695030@nixpkgs.nixlore.dev>
In-Reply-To: <6448@nixpkgs.nixlore.dev>
References: <6448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6448#issuecomment-75695030
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor fixed everything but the type=simple. Reason is that ddclient is by nature async. The moment it forks off it's not "ready" in the sense that it updated the dynamic ip so simple should be appropriate.

Travis failure unrelated as always.

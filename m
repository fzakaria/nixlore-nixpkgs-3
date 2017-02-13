From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab (and few others) use nix store to keep passwords
Date: Mon, 13 Feb 2017 22:38:36 +0000
Message-ID: <18881.c279546626@nixpkgs.nixlore.dev>
In-Reply-To: <18881@nixpkgs.nixlore.dev>
References: <18881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18881#issuecomment-279546626
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mguentner cjdns is actually an example of a service that does not leak lots of secrets into the store ... it could easily be extended to also read the list of authorized password *hashes* at run-time as well, if reversing them was considered trivial (if you can demonstrate that, please file a bug).

(EDIT: I certainly hope they are hashes, at any rate, if not that'd be kind of awful ...)
(EDIT2: I was wrong, sorry)

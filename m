From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Fri, 22 Nov 2019 08:57:08 +0000
Message-ID: <73332.c557448843@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-557448843
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 3d832dee disables gui and ``pinentry`` by default to solve a dependency cycle. The problem is that this also breaks ``gpg-agent`` in the process. We need a different solution, since breaking ``gpg-agent`` in order to solve a technical problem is not really viable in the long run. Any comments @flokli and @fpletz?

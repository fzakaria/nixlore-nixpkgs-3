From: "kvaster" <kvaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cassandra: Argument list too long
Date: Sat, 08 Jun 2019 16:04:56 +0000
Message-ID: <62765.c500135703@nixpkgs.nixlore.dev>
In-Reply-To: <62765@nixpkgs.nixlore.dev>
References: <62765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62765#issuecomment-500135703
X-GitHub-Login: kvaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that problem is due to makeWrapper does not care about moving exec file in case wrapper and exec file are the same. I've made test overlay for me and changed makeWraper to wrapProgram and cassandra works now. But I need to tweak cassandra nix files in order to have good configuration...

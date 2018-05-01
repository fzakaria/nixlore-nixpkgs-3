From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc no longer builds on armv7l-linux
Date: Tue, 01 May 2018 17:07:43 +0000
Message-ID: <39697.c385726323@nixpkgs.nixlore.dev>
In-Reply-To: <39697@nixpkgs.nixlore.dev>
References: <39697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39697#issuecomment-385726323
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered the problem was that I was setting `nixpkgs.system`, rather than `nixpkgs.localSystem.system` in my nixops configurations. Apparently, I didn't get the memo that these were no longer equivalent.

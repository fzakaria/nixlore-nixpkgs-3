From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 04:23:40 +0000
Message-ID: <61923.c609557387@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609557387
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't want to argue about the meaning of words, it's counterproductive.

The problem is, the configuration `user = "git"; database.user = "gitea"; database.createDatabase = true;` makes sense, it worked before (with all its flaws that I'm well aware of), and it doesn't work now.

The requirement for `user` to be the same as `database.user` is just an implementation detail, it isn't logically necessary. So I say that it shouldn't be forced on users (who have a previously working configuration) just because it allows to simplify the implementation.

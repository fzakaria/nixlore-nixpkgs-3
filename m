From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: fix kbfs mount path check
Date: Mon, 07 May 2018 08:16:23 +0000
Message-ID: <40080.c386993113@nixpkgs.nixlore.dev>
In-Reply-To: <40080@nixpkgs.nixlore.dev>
References: <40080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40080#issuecomment-386993113
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this does look like it'll work in most scenarios it doesn't solve the overall problem in #31261 as it's now just looking at two options of hardcoded mountpoint.  A better solution would be to have the wrapper (I may have used the wrong word, if so, sorry) check for where keybase is mounted and then use that.

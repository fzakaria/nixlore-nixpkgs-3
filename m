From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: Configurable download directory permissions
Date: Sun, 23 Feb 2020 20:57:01 +0000
Message-ID: <70542.c590115150@nixpkgs.nixlore.dev>
In-Reply-To: <70542@nixpkgs.nixlore.dev>
References: <70542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70542#issuecomment-590115150
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, this change made the transmission service unusable with default settings.

1. The download dir is a subdir of the home dir
1. The home dir is 0700
1. Therefore, nobody except the owner can traverse to the download dir

I have to also echo #55161 - why do the directories get their permissions set *on every load of the service*?

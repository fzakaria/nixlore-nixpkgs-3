From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Wed, 15 Jan 2020 16:04:27 +0000
Message-ID: <77762.c574728412@nixpkgs.nixlore.dev>
In-Reply-To: <77762@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#issuecomment-574728412
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best option for the service might be to use the stateVersion to determine the default package. This is because upgrading changes the application state irreversably, so we want users who are currently using 1.x to make a conscious choice on that. 
On the other hand we want new users to get the latest version by default.

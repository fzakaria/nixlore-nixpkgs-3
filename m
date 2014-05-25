From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add 'gvfs' when using GNOME3 desktop
Date: Sun, 25 May 2014 17:43:20 +0000
Message-ID: <2744.c44140842@nixpkgs.nixlore.dev>
In-Reply-To: <2744@nixpkgs.nixlore.dev>
References: <2744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2744#issuecomment-44140842
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: chromium calls xdg-open and xdg-open calls gvfs-open. If gvfs-open fails, it tries gnome-open, and that's where the above error comes from. It seems gvfs is the "most correct" dependency to add then (because it is tested first).

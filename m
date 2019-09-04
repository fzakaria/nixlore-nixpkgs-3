From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Wed, 04 Sep 2019 21:32:37 +0000
Message-ID: <67115.r283908529@nixpkgs.nixlore.dev>
In-Reply-To: <67115@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#pullrequestreview-283908529
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add various libs to `buildInputs` for the application to be properly wrapped.
Else, when you launch a file chooser within the app, it will crash with " No GSettings schemas are installed on the system". Note that's in pure environments.

Perhaps add `libPath` to `buildInputs`.

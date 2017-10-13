From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin3: 1.22.1 -> 1.22.2
Date: Fri, 13 Oct 2017 20:55:34 +0000
Message-ID: <30329.c336565075@nixpkgs.nixlore.dev>
In-Reply-To: <30329@nixpkgs.nixlore.dev>
References: <30329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30329#issuecomment-336565075
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a hint from of @LnL7 it became clear that it's configure script picks up impurity from the provided OS (it would be awesome if Travis builds in a sandbox too). Adding `configureFlags = [ "--with-pgsql=${postgresql}" ]` fixed the problem for me locally.

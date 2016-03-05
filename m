From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sat, 05 Mar 2016 09:21:34 +0000
Message-ID: <13667.c192610597@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192610597
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you use `propagatedBuildInputs`? It is needed if you want to propagate specified dependencies to packages which use _yours_ as a dependency -- it shouldn't have any effect on runtime dependencies.

If you need to add runtime GStreamer plugins, the proper way is to use `wrapProgram`. It may work without it but these plugins won't actually be available.

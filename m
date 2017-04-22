From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kdeapps 17.04
Date: Sat, 22 Apr 2017 12:59:43 +0000
Message-ID: <25094.c296371652@nixpkgs.nixlore.dev>
In-Reply-To: <25094@nixpkgs.nixlore.dev>
References: <25094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25094#issuecomment-296371652
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not? It's just a library like any other.

The `master` branch is using Qt 5.8, but your system has only Qt 5.6. When you run the Qt 5.8-based application, it will search your system for QPA platform plugins to provide desktop integration. When it finds the Qt 5.6-based QPA plugins, it will load them and then crash, as is well documented (#17448 #15498 and several others I can't recall).

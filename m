From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xapps: move gobject-introspection to buildInputs
Date: Tue, 11 Feb 2020 03:40:18 +0000
Message-ID: <79780.c584466474@nixpkgs.nixlore.dev>
In-Reply-To: <79780@nixpkgs.nixlore.dev>
References: <79780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79780#issuecomment-584466474
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that would be for the generator but typelibs itself are runtime dependencies so they should go to regular `buildInputs`. Perhaps even propagated ones since the GIR files include GObject (not sure).

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Mon, 12 Aug 2019 04:16:31 +0000
Message-ID: <66391.c520294687@nixpkgs.nixlore.dev>
In-Reply-To: <66391@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#issuecomment-520294687
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle thanks for the review!

I've incorporated your changes, but I'm wondering, what's the purpose of moving the python module to `.hidden`?

The error was because in `coreschema/encodings/corejson` there are no imports defined. This caused an error about the objects not being found. It seems to have disappeared after using your way to fetch from Github.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Sun, 29 Dec 2019 17:25:00 +0000
Message-ID: <76646.c569525247@nixpkgs.nixlore.dev>
In-Reply-To: <76646@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-569525247
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I think it is great for developers to be able to use Poetry in Nix for creating reproducible environments and applications (I will be using it myself), I am a bit skeptical towards using it in Nixpkgs.

Lock files make it quick and easy to package exactly what upstream intended, however, that's not always good. For example, they pin patch versions which means distributing security updates becomes harder. That, along with reporting to upstream issues we encounter is I think an important role of distributions. Clearly, this remark isn't just applicable to poetry2nix but also other such converters as well as Docker images.

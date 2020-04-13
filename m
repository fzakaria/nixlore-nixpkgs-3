From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Mon, 13 Apr 2020 21:10:54 +0000
Message-ID: <50286.c613099924@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-613099924
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't noticed this PR when creating mine, but I think https://github.com/NixOS/nixpkgs/pull/85169 supersedes this one. Let me tell you why:

* extensions are now included as a submodule (`share/extensions`), no need to fetch them separately 
* same for lib2geom which is now kept as an in-tree copy (`src/2geom`)

The only thing I am unsure about is `glib-networking` which is present in your changeset, but I am unsure why you've added it. Can you please elaborate?

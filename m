From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:47:37 +0000
Message-ID: <567389.r6378392413@nixpkgs.nixlore.dev>
In-Reply-To: <567389@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#pullrequestreview-6378392413
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The more you look at this code, the more your head starts to spin. On one hand, you’re removing a large number of `/` characters—presumably to avoid unnecessary string-escaping operations—but on the other hand, you’re adding a significant amount of new Bash code, especially toward the end. Is this intended as an intermediate step? Is the new Bash code unavoidable in these places? And, most importantly: do you have a test case for me?

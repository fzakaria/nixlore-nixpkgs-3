From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv cannot be built with keepDebugInfo
Date: Fri, 19 Jul 2019 11:49:19 +0000
Message-ID: <64980.c513200051@nixpkgs.nixlore.dev>
In-Reply-To: <64980@nixpkgs.nixlore.dev>
References: <64980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64980#issuecomment-513200051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'd say it's more like that commit ended a short period in history where `allowedRequisites` was omitted by (my) mistake.

BTW, `keepDebugInfo stdenv` seems to "build" just fine, but the way you created the overlay apparently caused it to try yet another iteration of stdenv bootstrapping (or something like that), and I wouldn't even expect you to want that.  I'm not aware of suitability of overlays to replace stdenv (I just don't know this.).

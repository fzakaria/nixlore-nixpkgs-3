From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Thu, 27 Mar 2014 07:20:27 +0000
Message-ID: <2020.c38775085@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38775085
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the fact that we use global font configuration has been preventing me from fontconfig update. See e40a0597. The problem is that the xml format changed, so the files distributed by default are mutually incompatible. Moreover, when fontconfig finds an ivalid one, it fails to load any config at all (IMO bug), resulting into unusable state. (EDIT: this in turn prevents updating pango and transitively librsvg for a long time.)

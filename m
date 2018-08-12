From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: fix build on Darwin
Date: Sun, 12 Aug 2018 10:47:39 +0000
Message-ID: <44912.c412334300@nixpkgs.nixlore.dev>
In-Reply-To: <44912@nixpkgs.nixlore.dev>
References: <44912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44912#issuecomment-412334300
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iconv in this case is used only for character conversions at build time, which means I should make it a `nativeBuildInput`. In this case, is it conditional, since only darwin provides the `iconv` executable via a separate package?

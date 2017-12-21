From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Thu, 21 Dec 2017 21:39:48 +0000
Message-ID: <19741.c353464331@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-353464331
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, good to know that repos other than central are pretty common -- thanks for the concrete examples!

> The rest specify how to name jars. If pom.xml uses these and they are not handled, it just won't build.

I did a quick google for `maven destFileName`, `maven outputDirectory`, and `maven stripVersion` -- in all three cases, google is pointing me at the dependency plugin.  But it would seem to me that, in order to fetch artifacts and construct a local maven repo, all we care about are the [maven coordinates](https://maven.apache.org/pom.html#Maven_Coordinates) (5 things: GAV + packaging & classifier) ... what am I missing?  Do you have an example `pom.xml` that uses these features?

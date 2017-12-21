From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Thu, 21 Dec 2017 21:23:46 +0000
Message-ID: <19741.c353461169@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-353461169
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not handle maven repositories other than Central. Not sure how often that comes up in practice for open source projects

It will come up very often: http://mvnrepository.com/repos. Sonatype Releases end up in Central, but most other repositories don't. Clojure projects use Clojars primarily. Or, just from yesterday, Hadoop: #32893. Check their POM: https://github.com/apache/hadoop/blob/release-3.0.0-RC1/pom.xml#L61

> I'm not sure what the other three things are. If they're options to the maven dependency plugin, I'm not sure they really matter, since the goal is to create a valid normally-formed local repo, not download maven artifacts in a one-off fashion.

The rest specify how to name jars. If POM uses any of these options, this script will fail to generate proper Nix to fetch jars in the first place.

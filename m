From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Thu, 23 Nov 2017 02:33:57 +0000
Message-ID: <19741.c346520422@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-346520422
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I came up with for apache commons-lang:
```
$ cat default.nix
with import <nixpkgs> {};

{} :

let

  repoInfo = import ./repo.nix {
    fetchMaven=javaPackages.fetchMaven;
  };

in

javaPackages.mavenbuild rec{
  name = "commons-lang";
  version = "3.5";

  src = fetchgit {
    url = https://git-wip-us.apache.org/repos/asf/commons-lang.git;
    rev = "36f98d87b24c2f542b02abbf6ec1ee742f1b158b"; #sha1 of LANG_3_5 tag;
    sha256 = "16wx2jg8pcfb5mg28pwyihv3gkhgnr3gj2146kps2lngskbpxwpk";
  };

  mavenDeps = repoInfo;

  quiet = false;
  skipTests = false;

  meta = {};

  m2Path = "/org/apache/commons/commons-lang3/${version}";
}
```

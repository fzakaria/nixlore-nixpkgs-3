From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: helpful 'fetchFromGithub' typo message
Date: Sun, 16 Feb 2020 10:43:12 +0000
Message-ID: <79854.c586691358@nixpkgs.nixlore.dev>
In-Reply-To: <79854@nixpkgs.nixlore.dev>
References: <79854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79854#issuecomment-586691358
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish it was not an error, but a valid alias.

Maybe even rethink `fetch*` idiom. For example, put all fetchers into one collection:
```
fetch = {
  url = fetchUrl;
  zip = fetchZip;
  github = fetchFromGitHub;
  ...
};

{ stdenv, fetch, ... }:
stdenv.mkDerivation {
  srcs = [ 
    (fetch.url {
     ...
     })
    (fetch.github {
     ...
     })
  ];
```

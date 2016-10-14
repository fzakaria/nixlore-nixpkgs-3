From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Fri, 14 Oct 2016 11:50:03 +0000
Message-ID: <19311.c253779560@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-253779560
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! I'd be glad if we can benefit from unified NIXON format for fetchers.
I've read your examples but I couldn't get it how exactly could `goDeps` definition look using it. Something like?

```
goDeps = [ 
  {
    goPackagePath = "github.com/Masterminds/vcs";
    fetchdata = {
      type = "FromGitHub";
      owner = "Masterminds";
      repo = "vcs";
      rev = "fbe9fb6ad5b5f35b3e82a7c21123cfc526cbf895";
      sha256 = "09rdq8k2smwgy6wdslddcq13wg3lzd4amzpy0f8kd0hlxxvas89c";
    };
  }
];
```

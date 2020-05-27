From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Wed, 27 May 2020 21:39:23 +0000
Message-ID: <88821.c634956300@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-634956300
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the issue you were having with if statements? It should have worked. Although, it might be easier to index a set for this case:

```nix
{
  sha256 = {
    "eu" = "0000000000000000000000000000000000000000000000000000000000000000";
    "jp" = "0000000000000000000000000000000000000000000000000000000000000000";
    "us" = "17ce077343c6133f8c9f2d6d6d9a4ab62c8cd2aa57c40aea1f490b4c8bb21d91";
  }.${region};
}
```
